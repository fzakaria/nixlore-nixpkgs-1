From: "xTrayambak" <xTrayambak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: louvre
Date: Sun, 25 Aug 2024 08:00:56 +0000
Message-ID: <337191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337191
X-GitHub-Login: xTrayambak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build any compositor written with Louvre.

### Build log
```
[12/13] Compiling C++ object gogh.p/src_gogh_dndmgr.cc.o
FAILED: gogh.p/src_gogh_dndmgr.cc.o 
g++ -Igogh.p -I. -I.. -I/nix/store/azgm1pal800fhj05h7xcw8chby2gmawg-louvre-2.2.0-1-dev/include/Louvre -I/nix/store/dhafvd6slhk8hz8g0hvqnqh5i9fmqma4-wayland-1.23.0-dev/include -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -std=c++14 -O0 -g -MD -MQ gogh.p/src_gogh_dndmgr.cc.o -MF gogh.p/src_gogh_dndmgr.cc.o.d -o gogh.p/src_gogh_dndmgr.cc.o -c ../src/gogh_dndmgr.cc
In file included from /nix/store/1vp54ln0frvhzgasr2a377mfbwvqdm6i-glibc-2.39-52-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/1vp54ln0frvhzgasr2a377mfbwvqdm6i-glibc-2.39-52-dev/include/stdint.h:26,
                 from /nix/store/zw4dkm2hl72kfz7j2ci4qbc0avgxzz75-gcc-13.3.0/lib/gcc/x86_64-unknown-linux-gnu/13.3.0/include/stdint.h:9,
                 from /nix/store/azgm1pal800fhj05h7xcw8chby2gmawg-louvre-2.2.0-1-dev/include/Louvre/protocols/Wayland/wayland.h:6,
                 from /nix/store/azgm1pal800fhj05h7xcw8chby2gmawg-louvre-2.2.0-1-dev/include/Louvre/LNamespaces.h:4,
                 from /nix/store/azgm1pal800fhj05h7xcw8chby2gmawg-louvre-2.2.0-1-dev/include/Louvre/LObject.h:4,
                 from /nix/store/azgm1pal800fhj05h7xcw8chby2gmawg-louvre-2.2.0-1-dev/include/Louvre/LFactoryObject.h:4,
                 from /nix/store/azgm1pal800fhj05h7xcw8chby2gmawg-louvre-2.2.0-1-dev/include/Louvre/LSeat.h:4,
                 from ../src/gogh_dndmgr.cc:1:
/nix/store/1vp54ln0frvhzgasr2a377mfbwvqdm6i-glibc-2.39-52-dev/include/features.h:414:4: warning: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Wcpp]
  414 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
In file included from /nix/store/azgm1pal800fhj05h7xcw8chby2gmawg-louvre-2.2.0-1-dev/include/Louvre/LSurface.h:5,
                 from /nix/store/azgm1pal800fhj05h7xcw8chby2gmawg-louvre-2.2.0-1-dev/include/Louvre/LSeat.h:6:
/nix/store/azgm1pal800fhj05h7xcw8chby2gmawg-louvre-2.2.0-1-dev/include/Louvre/LTexture.h:9:10: fatal error: drm_fourcc.h: No such file or directory
    9 | #include <drm_fourcc.h>
      |          ^~~~~~~~~~~~~~
compilation terminated.
ninja: build stopped: subcommand failed.
```
### Additional context

Other Wayland compositors are simply patched to redirect to `<libdrm/drm_fourcc.h>` instead of `<drm_fourcc.h>`.
Upon checking the Nix manifest for the package, yep. It was never patched to fix this.

### Notify maintainers

@2xsaiko

### Metadata
```console
➜  ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.3, NixOS, 24.11 (Vicuna), 24.11.20240806.2a13929`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/dhx8jy0daaixvksw59ky6i3gnjdph0xr-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337191
