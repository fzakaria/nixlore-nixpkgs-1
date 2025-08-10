From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Sun, 10 Aug 2025 10:15:57 +0000
Message-ID: <412324.c3172524585@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3172524585
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @Hegz. Okay, so the problem seems to be that the `nvidia-cdi-hook create-symlinks` command is trying to remove the existing symlink (if it exists) from a RO filesystem:

```
❯ docker run --rm --device=nvidia.com/gpu=all -v /nix:/nix  -it ubuntu:latest nvidia-smi -L
docker: Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running createContainer hook #0: exit status 1, stdout: , stderr: time="2025-08-10T12:13:47+02:00" level=info msg="Symlinking /home/ereslibre/.local/share/docker/rootfs/overlayfs/5e65450671e764fe9ebc469f3a05bc2850e14aa6546cee3e24d95a981c25e79c/nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/gbm/nvidia-drm_gbm.so to ../libnvidia-allocator.so.1"
time="2025-08-10T12:13:47+02:00" level=error msg="failed to create link [../libnvidia-allocator.so.1 /nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/gbm/nvidia-drm_gbm.so]: failed to create symlink: failed to remove existing file: remove /home/ereslibre/.local/share/docker/rootfs/overlayfs/5e65450671e764fe9ebc469f3a05bc2850e14aa6546cee3e24d95a981c25e79c/nix/store/dld8a5q2bw5znfwha3x0xfw6b6mpvnw2-nvidia-x11-570.181-6.12.41/lib/gbm/nvidia-drm_gbm.so: read-only file system": unknown

Run 'docker run --help' for more information
```

The problem here is in https://github.com/NVIDIA/nvidia-container-toolkit/blob/450757565d53c7fa0262729f92e6ad7dee39a2e7/internal/lookup/symlinks/symlink.go#L39-L50

I think it would be worth to check whether the link that exists is the same as the one that would be created, and skip the operation in that case. That would fix the issue for us, and I think that behavior would make sense for upstream too.

I'm opening an issue for nvidia-container-toolkit and proposing a PR too, will follow up on this issue.
