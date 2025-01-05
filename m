From: "fschn90" <fschn90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Nvidia X11
Date: Sun, 05 Jan 2025 21:23:52 +0000
Message-ID: <371259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371259
X-GitHub-Login: fschn90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:
```bash
sudo nixos-rebuild switch 
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error: builder for '/nix/store/318xj6zhy7ign21vi9zhzp31mamygz6n-nvidia-x11-555.58.02-6.12.8.drv' failed with exit code 2;
       last 25 log lines:
       >   179 |     const static unsigned attempts = 3;
       >       |     ^~~~~
       >   CC [M]  /build/NVIDIA-Linux-x86_64-555.58.02/kernel/nvidia-drm/nvidia-drm-utils.o
       >   CC [M]  /build/NVIDIA-Linux-x86_64-555.58.02/kernel/nvidia-drm/nvidia-drm-crtc.o
       >   CC [M]  /build/NVIDIA-Linux-x86_64-555.58.02/kernel/nvidia-drm/nvidia-drm-encoder.o
       >   CC [M]  /build/NVIDIA-Linux-x86_64-555.58.02/kernel/nvidia-drm/nvidia-drm-connector.o
       >   CC [M]  /build/NVIDIA-Linux-x86_64-555.58.02/kernel/nvidia-drm/nvidia-drm-gem.o
       >   CC [M]  /build/NVIDIA-Linux-x86_64-555.58.02/kernel/nvidia-drm/nvidia-drm-fb.o
       >   CC [M]  /build/NVIDIA-Linux-x86_64-555.58.02/kernel/nvidia-drm/nvidia-drm-modeset.o
       > /build/NVIDIA-Linux-x86_64-555.58.02/kernel/nvidia-drm/nvidia-drm-drv.c:207:6: error: 'const struct drm_mode_config_funcs' has no member named 'output_poll_changed'
       >   207 |     .output_poll_changed = nv_drm_output_poll_changed,
       >       |      ^~~~~~~~~~~~~~~~~~~
       > /build/NVIDIA-Linux-x86_64-555.58.02/kernel/nvidia-drm/nvidia-drm-drv.c:207:28: error: initialization of 'struct drm_atomic_state * (*)(struct drm_device *)' from incompatible pointer type 'void (*)(str
uct drm_device *)' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Werror=incompatible-pointer-types8;;]
       >   207 |     .output_poll_changed = nv_drm_output_poll_changed,
       >       |                            ^~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/NVIDIA-Linux-x86_64-555.58.02/kernel/nvidia-drm/nvidia-drm-drv.c:207:28: note: (near initialization for 'nv_mode_config_funcs.atomic_state_alloc')
       > cc1: some warnings being treated as errors
       > make[4]: *** [/nix/store/c9gjq3ki580lk12wi3nm8342x5bry07i-linux-6.12.8-dev/lib/modules/6.12.8/source/scripts/Makefile.build:229: /build/NVIDIA-Linux-x86_64-555.58.02/kernel/nvidia-drm/nvidia-drm-drv.o]
Error 1
       > make[4]: *** Waiting for unfinished jobs....
       > make[3]: *** [/nix/store/c9gjq3ki580lk12wi3nm8342x5bry07i-linux-6.12.8-dev/lib/modules/6.12.8/source/Makefile:1937: /build/NVIDIA-Linux-x86_64-555.58.02/kernel] Error 2
       > make[2]: *** [/nix/store/c9gjq3ki580lk12wi3nm8342x5bry07i-linux-6.12.8-dev/lib/modules/6.12.8/source/Makefile:224: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/c9gjq3ki580lk12wi3nm8342x5bry07i-linux-6.12.8-dev/lib/modules/6.12.8/build'
       > make[1]: *** [Makefile:224: __sub-make] Error 2
       > make[1]: Leaving directory '/nix/store/c9gjq3ki580lk12wi3nm8342x5bry07i-linux-6.12.8-dev/lib/modules/6.12.8/source'
       > make: *** [Makefile:89: modules] Error 2
       For full logs, run 'nix log /nix/store/318xj6zhy7ign21vi9zhzp31mamygz6n-nvidia-x11-555.58.02-6.12.8.drv'.
error: 1 dependencies of derivation '/nix/store/ddaq0jixg513n4d6si6qw52dgwq68jj0-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a1q0k2c4iqnwsgyknhmx6kq5p7k1qkq6-firmware.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ggy7v57ssf4zxirv58jviz0c196p17sv-linux-6.12.8-modules.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qvrw1rf8kjliz4hf0ggrda573chvaw3p-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/63c6av82crqh859pb45qbvk0kpfrwj1g-nixos-system-oide-24.11.20250103.d29ab98.drv' failed to build
```
## Build log

Build Log

## Additional context

Thinkpad T490
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241210.a0f3e10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/va0p2i72cm2ljwm084a0g6ji41s5qnyz-source`
## Notify maintainers

@Kiskae @NklsCh @edwtjo
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371259
