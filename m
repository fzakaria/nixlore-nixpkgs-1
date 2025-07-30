From: "BeatScherrer" <BeatScherrer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: broken for podman start [container] and distrobox with both docker and podman backends
Date: Wed, 30 Jul 2025 11:49:20 +0000
Message-ID: <412324.c3135941758@nixpkgs.nixlore.dev>
In-Reply-To: <412324@nixpkgs.nixlore.dev>
References: <412324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412324#issuecomment-3135941758
X-GitHub-Login: BeatScherrer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a distrobox overlay to `main` branch:
```
(final: prev: {
  distrobox = prev.distrobox.overrideAttrs (oldAttrs: {
    version = "master";
    src = prev.fetchFromGitHub {
    owner = "89luca89";
    repo = "distrobox";
    rev = "main";
    sha256 = "sha256-GsIahsaIETM9ZtSOvnyiu/zeccDJuqGra4oUH4hYbWY=";
    };
  });
})
```
```
/run/current-system/sw/bin/distrobox -> /nix/store/nmg9cx7qqwy2p227vif330789mxlf252-distrobox-master/bin/distrobox
```

running a test ubuntu container:
```
distrobox create -i ubuntu:latest --name test --additional-flags "--device=nvidia.com/gpu=all"
```
also resulted in symlink errors:
```
Error response from daemon: failed to create task for container: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running createContainer hook #0: exit status 1, stdout: , stderr: time="2025-07-30T13:44:00+02:00" level=info msg="Symlinking /var/lib/docker/overlay2/28c20cf9832a127dc2239ee334b6070551a0034130fae9702e87827ffd3a57f2/merged/nix/store/hzkybjy0817f2zz7rympnjgfqzibmdh3-nvidia-x11-570.172.08-6.15.8/lib/gbm/nvidia-drm_gbm.so to ../libnvidia-allocator.so.1"
time="2025-07-30T13:44:00+02:00" level=error msg="failed to create link [../libnvidia-allocator.so.1 /nix/store/hzkybjy0817f2zz7rympnjgfqzibmdh3-nvidia-x11-570.172.08-6.15.8/lib/gbm/nvidia-drm_gbm.so]: failed to create symlink: failed to remove existing file: remove /var/lib/docker/overlay2/28c20cf9832a127dc2239ee334b6070551a0034130fae9702e87827ffd3a57f2/merged/nix/store/hzkybjy0817f2zz7rympnjgfqzibmdh3-nvidia-x11-570.172.08-6.15.8/lib/gbm/nvidia-drm_gbm.so: read-only file system": unknown
Error: failed to start containers: test
```

~~using the distrobox local install via `install` script let's me create and log into the `test` container (nix store is not mounted but that's done in the nix derivation, so that's expected)~~

using the locally installed `main` distrobox (`71cf8295fb74bb2805904cb3fb497556331ec169`) now results in
```
$ distrobox create -n arch -i archlinux:latest --additional-flags "--device nvidia.com/gpu=all" --init && distrobox enter arch
/bin/sh: symbol lookup error: /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6: undefined symbol: __nptl_change_stack_perm, version GLIBC_PRIVATE
/bin/sh: symbol lookup error: /nix/store/lmn7lwydprqibdkghw7wgcn21yhllz13-glibc-2.40-66/lib/libc.so.6: undefined symbol: __nptl_change_stack_perm, version GLIBC_PRIVATE
```

```
$ distrobox create -n arch -i archlinux:latest --additional-flags "--device nvidia.com/gpu=all -e LD_LIBRARY_PATH=/lib64:/lib" --init && distrobox enter arch
$ sudo pacman -Syu mesa-utils && glxinfo | grep renderer
OpenGL renderer string: NVIDIA GeForce RTX 3060 Laptop GPU/PCIe/SSE2
```

When I create a ubuntu container with `--init` it seems to work:
```
$ distrobox create -i ubuntu:latest --name test --additional-flags "--device=nvidia.com/gpu=all" --init && distrobox enter test
(test)$ sudo apt install mesa-utils
(test)$ glxinfo | grep renderer
OpenGL renderer string: NVIDIA GeForce RTX 3060 Laptop GPU/PCIe/SSE2
```
