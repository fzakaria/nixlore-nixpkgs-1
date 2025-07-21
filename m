From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Mon, 21 Jul 2025 19:08:21 +0000
Message-ID: <412324.c3098037360@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3098037360
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Anseryde I think you are hitting an incarnation of https://github.com/NixOS/nixpkgs/issues/338511#issuecomment-2341470310 (check also the messages that follow that one).

I think this is Rocky Linux not being compatible with newer glibc's. I don't know why this is the case. If you find out I'd love to know the reason. If I find the time I will look into it, but I don't consider it a priority.

```
ereslibre in 🌐 hulk in distrobox on  main on ☁️  (auto)
❯ DBX_CONTAINER_MANAGER="docker" ./distrobox create -n distrobox-test -i quay.io/toolbx-images/rockylinux-toolbox:9 --additional-flags "-e LD_LIBRARY_PATH=/lib64:/lib --device nvidia.com/gpu=all" --init
Creating 'distrobox-test' using image quay.io/toolbx-images/rockylinux-toolbox:9         [ OK ]
Distrobox 'distrobox-test' successfully created.
To enter, run:

distrobox enter distrobox-test

Successfully copied 2.56kB to /tmp/distrobox-test.os-release

ereslibre in 🌐 hulk in distrobox on  main on ☁️  (auto)
❯ DBX_CONTAINER_MANAGER="docker" ./distrobox enter distrobox-test
Starting container...                            [ OK ]
Installing basic packages...                     [ OK ]
Setting up devpts mounts...                      [ OK ]
Setting up read-only mounts...                   [ OK ]
Setting up read-write mounts...                  [ OK ]
Setting up host's sockets integration...         [ OK ]
Integrating host's themes, icons, fonts...       [ OK ]
Setting up distrobox profile...                  [ OK ]
Setting up sudo...                               [ OK ]
Setting up user groups...                        [ OK ]
Setting up user's group list...                  [ OK ]
Adding user...                                   [ OK ]
Ensuring user's access...                        [ OK ]
Setting up init system...                        [ OK ]
Firing up init system...                         [ OK ]

Container Setup Complete!
This is the Z Shell configuration function for new users,
zsh-newuser-install.
You are seeing this message because you have no zsh startup files
(the files .zshenv, .zprofile, .zshrc, .zlogin in the directory
~).  This function can help you with a few settings that should
make your use of the shell easier.

You can:

(q)  Quit and do nothing.  The function will be run again next time.

(0)  Exit, creating the file ~/.zshrc containing just a comment.
     That will prevent this function being run again.

(1)  Continue to the main menu.

--- Type one of the keys in parentheses ---

Aborting.
The function will be run again next time.  To prevent this, execute:
  touch ~/.zshrc
⚠️  First time user password setup ⚠️
Changing password for user ereslibre.
New password:
Retype new password:
passwd: all authentication tokens updated successfully.
📦[ereslibre@distrobox-test]~/projects/distrobox% /lib64/ld-linux-x86-64.so.2 /usr/bin/nvidia-smi -L
GPU 0: NVIDIA GeForce RTX 4090 (UUID: GPU-c475e08b-0cc5-f5aa-4326-99699429b449)
GPU 1: NVIDIA GeForce RTX 2080 SUPER (UUID: GPU-5cca1a6f-7cee-b649-40f0-2d3ecb0aa207)
📦[ereslibre@distrobox-test]~/projects/distrobox%
```
