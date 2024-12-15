From: "lukasl-dev" <lukasl-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-settings
Date: Sun, 15 Dec 2024 22:26:53 +0000
Message-ID: <365452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365452
X-GitHub-Login: lukasl-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

Whenever I set `hardware.nvidia.nvidiaSettings = true`, I am getting a build error when switching my host.

## Build log

Build Log
```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/4bk8cmp2jld3i48zi4wyzlkqbc9cfgwg-nvidia-settings-565.57.01.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/zlmlfcy558vnrld87a1q8gfgmybamc6x-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: -j8 SHELL=/nix/store/syl4snn859kpqvn9qh91kr7n9i4dws04-bash-5.2p32/bin/bash NV_USE_BUNDLED_LIBJANSSON=0
make[1]: Entering directory '/build/source/src'
   CC           XF86Config-parser/DRI.c
   CC           XF86Config-parser/Device.c
   CC           XF86Config-parser/Extensions.c
   CC           XF86Config-parser/Files.c
   CC           XF86Config-parser/Flags.c
   CC           XF86Config-parser/Generate.c
   CC           XF86Config-parser/Input.c
   CC           XF86Config-parser/Keyboard.c
   CC           XF86Config-parser/Layout.c
   CC           XF86Config-parser/Merge.c
   CC           XF86Config-parser/Module.c
   CC           XF86Config-parser/Pointer.c
   CC           XF86Config-parser/Monitor.c
   CC           XF86Config-parser/Read.c
   CC           XF86Config-parser/Scan.c
   CC           XF86Config-parser/Screen.c
   CC           XF86Config-parser/Util.c
   CC           XF86Config-parser/Vendor.c
   CC           XF86Config-parser/Video.c
   CC           XF86Config-parser/Write.c
   LD           _out/Linux_x86_64/antialias.png.o
   OBJCOPY      _out/Linux_x86_64/antialias.png.o
   LD           _out/Linux_x86_64/background.png.o
   LD           _out/Linux_x86_64/background_tall.png.o
   LD           _out/Linux_x86_64/bnc_cable.png.o
   LD           _out/Linux_x86_64/bsd.png.o
   OBJCOPY      _out/Linux_x86_64/background.png.o
   LD           _out/Linux_x86_64/clock.png.o
   LD           _out/Linux_x86_64/color.png.o
   OBJCOPY      _out/Linux_x86_64/bsd.png.o
   OBJCOPY      _out/Linux_x86_64/bnc_cable.png.o
   LD           _out/Linux_x86_64/config.png.o
...skipping...
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[1]: *** [Makefile:381: _out/Linux_x86_64/gtk3/ctkcolorcorrectionpage.o] Error 1
make[1]: *** Waiting for unfinished jobs....
In file included from gtk+-2.x/ctkxvideo.c:23:
libXNVCtrlAttributes/NvCtrlAttributes.h:24:10: fatal error: vulkan/vulkan.h: No such file or directory
   24 | #include <vulkan/vulkan.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[1]: *** [Makefile:381: _out/Linux_x86_64/gtk3/ctkframelock.o] Error 1
make[1]: *** [Makefile:381: _out/Linux_x86_64/gtk3/ctkcurve.o] Error 1
make[1]: *** [Makefile:381: _out/Linux_x86_64/gtk3/ctkxvideo.o] Error 1
In file included from ./query-assign.h:28,
                 from ./config-file.h:23,
                 from gtk+-2.x/ctkconfig.h:35,
                 from gtk+-2.x/ctkscale.h:23,
                 from gtk+-2.x/ctkscale.c:23:
libXNVCtrlAttributes/NvCtrlAttributes.h:24:10: fatal error: vulkan/vulkan.h: No such file or directory
   24 | #include <vulkan/vulkan.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
In file included from gtk+-2.x/ctkcolorcorrection.c:22:
libXNVCtrlAttributes/NvCtrlAttributes.h:24:10: fatal error: vulkan/vulkan.h: No such file or directory
   24 | #include <vulkan/vulkan.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
In file included from gtk+-2.x/ctkui.h:23,
                 from gtk+-2.x/ctkui.c:21:
libXNVCtrlAttributes/NvCtrlAttributes.h:24:10: fatal error: vulkan/vulkan.h: No such file or directory
   24 | #include <vulkan/vulkan.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[1]: *** [Makefile:381: _out/Linux_x86_64/gtk3/ctkscale.o] Error 1
make[1]: *** [Makefile:381: _out/Linux_x86_64/gtk3/ctkcolorcorrection.o] Error 1
In file included from ./query-assign.h:28,
                 from ./config-file.h:23,
                 from gtk+-2.x/ctkconfig.h:35,
                 from gtk+-2.x/ctkgauge.h:23,
                 from gtk+-2.x/ctkgauge.c:23:
libXNVCtrlAttributes/NvCtrlAttributes.h:24:10: fatal error: vulkan/vulkan.h: No such file or directory
   24 | #include <vulkan/vulkan.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
make[1]: *** [Makefile:381: _out/Linux_x86_64/gtk3/ctkui.o] Error 1
make[1]: *** [Makefile:381: _out/Linux_x86_64/gtk3/ctkgauge.o] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:23: all] Error 2
```
## Additional context

- **GPU:** NVIDIA GeForce RTX 2080
- **Driver Version:** 565.57.01 (fails for older versions too)
- [Full Config on Github](https://github.com/lukasl-dev/nixos/blob/7567ad0eb99d45beee586575cce9a80ea2b4ab3e/modules/graphics/nvidia.nix)

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.05 (Uakari), 24.05.20241127.0c5b4ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/jld2gamlrnnfbs4z9cnz2yax9smas0g8-source`

## Notify maintainers

Not sure which maintainer to tag. [Git blame](https://github.com/NixOS/nixpkgs/blame/33b9d57c656e65a9c88c5f34e4eb00b83e2b0ca9/nixos/modules/hardware/video/nvidia.nix#L227) of the option definition, but from last year: @Gerg-L

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365452
