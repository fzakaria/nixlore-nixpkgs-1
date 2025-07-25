From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Fri, 25 Jul 2025 12:03:15 +0000
Message-ID: <412324.c3117531810@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3117531810
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ereslibre I have disabled virtualisation.docker.enableNvidia, which enabled nvidia-smi to run if I used "--gpus all", but both before and after I did this attempting to use the CDI method still gives this error:
'❯ distrobox create -n test -i archlinux:latest --additional-flags "-e LD_LIBRARY_PATH=/lib64:/lib --device nvidia.com/gpu=all" --init --additional-packages "systemd"
Creating 'test' using image archlinux:latest     [ OK ]
Distrobox 'test' successfully created.
To enter, run:

distrobox enter test

Successfully copied 2.05kB to /tmp/test.os-release

nix_configs on  main [⇡]
❯ distrobox enter test
Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running createContainer hook #0: exit status 1, stdout: , stderr: time="2025-07-25T19:58:05+08:00" level=info msg="Symlinking /var/lib/docker/overlay2/67f1562b0e5bc0ac2cef89db6df50601415732bed24b52d709e2b941b7316665/merged/nix/store/dkskqdbmc59yszxmnmndhi09dp7q3siq-nvidia-x11-575.64.03-6.15.7/lib/gbm/nvidia-drm_gbm.so to ../libnvidia-allocator.so.1"
time="2025-07-25T19:58:05+08:00" level=error msg="failed to create link [../libnvidia-allocator.so.1 /nix/store/dkskqdbmc59yszxmnmndhi09dp7q3siq-nvidia-x11-575.64.03-6.15.7/lib/gbm/nvidia-drm_gbm.so]: failed to create symlink: failed to remove existing file: remove /var/lib/docker/overlay2/67f1562b0e5bc0ac2cef89db6df50601415732bed24b52d709e2b941b7316665/merged/nix/store/dkskqdbmc59yszxmnmndhi09dp7q3siq-nvidia-x11-575.64.03-6.15.7/lib/gbm/nvidia-drm_gbm.so: read-only file system": unknown
Error: failed to start containers: test'

I don't know where to begin with debugging OCI hooks, but I did recall some other people on NixOS Discourse having similar issues under search results for "distrobox nvidia". I think I can't help anymore with this and will just try to use the software I need on my other dual-boot OS.
