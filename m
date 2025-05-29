From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linuxKernel.packages.linux_6_15.virtualbox
Date: Thu, 29 May 2025 18:12:59 +0000
Message-ID: <412144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412144
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Run `nix build github:NixOS/nixpkgs/nixos-unstable#linuxKernel.packages.linux_6_15.virtualbox` (currently on commit 4faa5f5321320e49a78ae7848582f684d64783e9) on an x86_64-linux system.
2. **ERROR**

Also happening on `master` branch.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16 SHELL=/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash INSTALL_MOD_PATH=\$\(out\)
=== Building 'vboxdrv' module ===
make[1]: Entering directory '/build/virtualbox-7.1.8-modsrc/vboxdrv'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/build M=/build/virtualbox-7.1.8-modsrc/vboxdrv SRCROOT=/build/virtualbox-7.1.8-modsrc/vboxdrv -j16 modules
make[2]: Entering directory '/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/build'
make[2]: warning: -j16 forced in submake: resetting jobserver mode.
make[3]: Entering directory '/build/virtualbox-7.1.8-modsrc/vboxdrv'
  CC [M]  linux/SUPDrv-linux.o
  CC [M]  SUPDrv.o
  CC [M]  SUPDrvGip.o
  CC [M]  SUPDrvSem.o
  CC [M]  SUPDrvTracer.o
  CC [M]  SUPLibAll.o
  CC [M]  common/string/strformatrt.o
  CC [M]  combined-agnostic1.o
  CC [M]  combined-agnostic2.o
  CC [M]  combined-os-specific.o
In file included from [01m[KSUPDrvSem.c:43[m[K:
[01m[KSUPDrvInternal.h:47:10:[m[K [01;31m[Kfatal error: [m[KVBox/cdefs.h: No such file or directory
   47 | #include [01;31m[K<VBox/cdefs.h>[m[K
      |          [01;31m[K^~~~~~~~~~~~~~[m[K
compilation terminated.
In file included from [01m[Klinux/SUPDrv-linux.c:42[m[K:
[01m[Klinux/../SUPDrvInternal.h:47:10:[m[K [01;31m[Kfatal error: [m[KVBox/cdefs.h: No such file or directory
   47 | #include [01;31m[K<VBox/cdefs.h>[m[K
      |          [01;31m[K^~~~~~~~~~~~~~[m[K
compilation terminated.
In file included from [01m[KSUPDrv.c:43[m[K:
[01m[KSUPDrvInternal.h:47:10:[m[K [01;31m[Kfatal error: [m[KVBox/cdefs.h: No such file or directory
   47 | #include [01;31m[K<VBox/cdefs.h>[m[K
      |          [01;31m[K^~~~~~~~~~~~~~[m[K
compilation terminated.
In file included from [01m[KSUPDrvGip.c:43[m[K:
[01m[KSUPDrvInternal.h:47:10:[m[K [01;31m[Kfatal error: [m[KVBox/cdefs.h: No such file or directory
   47 | #include [01;31m[K<VBox/cdefs.h>[m[K
      |          [01;31m[K^~~~~~~~~~~~~~[m[K
compilation terminated.
In file included from [01m[KSUPDrvTracer.c:43[m[K:
[01m[KSUPDrvInternal.h:47:10:[m[K [01;31m[Kfatal error: [m[KVBox/cdefs.h: No such file or directory
   47 | #include [01;31m[K<VBox/cdefs.h>[m[K
      |          [01;31m[K^~~~~~~~~~~~~~[m[K
compilation terminated.
make[5]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: SUPDrvSem.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[5]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: linux/SUPDrv-linux.o] Error 1
make[5]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: SUPDrv.o] Error 1
make[5]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: SUPDrvGip.o] Error 1
make[5]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: SUPDrvTracer.o] Error 1
[01m[KSUPLibAll.c:41:10:[m[K [01;31m[Kfatal error: [m[KVBox/sup.h: No such file or directory
   41 | #include [01;31m[K<VBox/sup.h>[m[K
      |          [01;31m[K^~~~~~~~~~~~[m[K
compilation terminated.
[01m[Kcommon/string/strformatrt.c:42:10:[m[K [01;31m[Kfatal error: [m[Kiprt/string.h: No such file or directory
   42 | #include [01;31m[K<iprt/string.h>[m[K
      |          [01;31m[K^~~~~~~~~~~~~~~[m[K
compilation terminated.
make[5]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: SUPLibAll.o] Error 1
[01m[Kcombined-agnostic2.c:38:10:[m[K [01;31m[Kfatal error: [m[Kinternal/iprt.h: No such file or directory
   38 | #include [01;31m[K"internal/iprt.h"[m[K
      |          [01;31m[K^~~~~~~~~~~~~~~~~[m[K
compilation terminated.
make[5]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: common/string/strformatrt.o] Error 1
[01m[Kcombined-os-specific.c:38:10:[m[K [01;31m[Kfatal error: [m[Kthe-linux-kernel.h: No such file or directory
   38 | #include [01;31m[K"the-linux-kernel.h"[m[K
      |          [01;31m[K^~~~~~~~~~~~~~~~~~~~[m[K
compilation terminated.
make[5]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: combined-agnostic2.o] Error 1
[01m[Kcombined-agnostic1.c:38:10:[m[K [01;31m[Kfatal error: [m[Kinternal/iprt.h: No such file or directory
   38 | #include [01;31m[K"internal/iprt.h"[m[K
      |          [01;31m[K^~~~~~~~~~~~~~~~~[m[K
compilation terminated.
make[5]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: combined-os-specific.o] Error 1
make[5]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/scripts/Makefile.build:203: combined-agnostic1.o] Error 1
make[4]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/Makefile:2003: .] Error 2
make[3]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory '/build/virtualbox-7.1.8-modsrc/vboxdrv'
make[2]: *** [/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/gl4zb4minm4ddaz31lhsx2rr964z1gjl-linux-6.15-dev/lib/modules/6.15.0/build'
make[1]: *** [/build/virtualbox-7.1.8-modsrc/vboxdrv/Makefile-footer.gmk:145: vboxdrv] Error 2
make[1]: Leaving directory '/build/virtualbox-7.1.8-modsrc/vboxdrv'
make: *** [Makefile:78: vboxdrv] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.8, NixOS, 25.11 (Xantusia), 25.11.20250523.063f43f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lima/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lima/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/lima/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lima/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lima/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/7rwmaip49agcl4dslip71n9lbn401z0m-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/2yhm6z5d2xvrz0w57lbfbllnvhws427l-lix-2.93.0/share`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/run/current-system/nixpkgs`

### Notify maintainers

@svanderburg @FriedrichAltheide @blitz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412144
