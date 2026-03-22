FROM nvidia/cuda:13.2.0-cudnn-devel-ubuntu24.04

ENV DEBIAN_FRONTEND=noninteractive

ENV PKG_LIST="openssh-server sudo git curl wget vim build-essential cmake gdb ninja-build zsh fish iputils-ping net-tools tmux screen htop"

RUN apt-get update && apt-get install -y $PKG_LIST \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p /var/run/sshd \
    && sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config \
    && sed -i 's/#PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config

RUN echo "ubuntu ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers

CMD ["/usr/sbin/sshd", "-D"]