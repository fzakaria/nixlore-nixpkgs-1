From: "CrumblyLiquid" <CrumblyLiquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: VirtualBox-GuestAdditions
Date: Thu, 27 Mar 2025 18:26:17 +0000
Message-ID: <393791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393791
X-GitHub-Login: CrumblyLiquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

This part of my configuration seems relevant:
```
  virtualisation.virtualbox.host.enable = true;
  virtualisation.virtualbox.host.enableExtensionPack = true;
  virtualisation.virtualbox.guest.enable = true;
  virtualisation.virtualbox.guest.dragAndDrop = true;
  virtualisation.virtualbox.guest.clipboard = true;
```

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/293683819

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/igia39pkwp66h2f7cbvggpc647zdjjc9-VirtualBox-GuestAdditions-b>
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1742934235 of file "./sbin/VBoxService"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
=== Building 'vboxguest' module ===
make[1]: Entering directory '/build/src/vboxguest-7.1.6_NixOS/vboxguest'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn>
make[2]: Entering directory '/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modu>
make[3]: Entering directory '/build/src/vboxguest-7.1.6_NixOS/vboxguest'
  CC [M]  VBoxGuest-linux.o
  CC [M]  VBoxGuest-common.o
  CC [M]  common/string/strformatrt.o
  CC [M]  combined-agnostic.o
  CC [M]  combined-os-specific.o
  LD [M]  vboxguest.o
vboxguest.o: warning: objtool: VBoxGuest_RTR0MemKernelCopyTo+0x13: redundant CLD
vboxguest.o: warning: objtool: VBoxGuest_RTR0MemKernelCopyFrom+0x13: redundant CLD
  MODPOST Module.symvers
  CC [M]  vboxguest.mod.o
  CC [M]  .module-common.o
  LD [M]  vboxguest.ko
  BTF [M] vboxguest.ko
Skipping BTF generation for vboxguest.ko due to unavailability of vmlinux
make[3]: Leaving directory '/build/src/vboxguest-7.1.6_NixOS/vboxguest'
make[2]: Leaving directory '/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modul>
make[1]: Leaving directory '/build/src/vboxguest-7.1.6_NixOS/vboxguest'
=== Building 'vboxsf' module ===
make[1]: Entering directory '/build/src/vboxguest-7.1.6_NixOS/vboxsf'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn>
make[2]: Entering directory '/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modu>
make[3]: Entering directory '/build/src/vboxguest-7.1.6_NixOS/vboxsf'
  CC [M]  vfsmod.o
  CC [M]  dirops.o
  CC [M]  lnkops.o
  CC [M]  regops.o
  CC [M]  utils.o
  CC [M]  VBoxGuestR0LibGenericRequest.o
  CC [M]  VBoxGuestR0LibHGCM.o
  CC [M]  VBoxGuestR0LibIdc.o
  CC [M]  VBoxGuestR0LibIdc-unix.o
  CC [M]  VBoxGuestR0LibInit.o
  CC [M]  VBoxGuestR0LibPhysHeap.o
  CC [M]  VBoxGuestR0LibSharedFolders.o
utils.c:1293:21: warning: initialization of 'int (*)(struct inode *, const struct qstr *, struct>
 1293 |     .d_revalidate = vbsf_dentry_revalidate,
      |                     ^~~~~~~~~~~~~~~~~~~~~~
utils.c:1293:21: note: (near initialization for 'vbsf_dentry_ops.d_revalidate')
  LD [M]  vboxsf.o
  MODPOST Module.symvers
  CC [M]  vboxsf.mod.o
  CC [M]  .module-common.o
  LD [M]  vboxsf.ko
  BTF [M] vboxsf.ko
Skipping BTF generation for vboxsf.ko due to unavailability of vmlinux
make[3]: Leaving directory '/build/src/vboxguest-7.1.6_NixOS/vboxsf'
make[2]: Leaving directory '/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modul>
make[1]: Leaving directory '/build/src/vboxguest-7.1.6_NixOS/vboxsf'
=== Building 'vboxvideo' module ===
make[1]: Entering directory '/build/src/vboxguest-7.1.6_NixOS/vboxvideo'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn>
make[2]: Entering directory '/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modu>
make[3]: Entering directory '/build/src/vboxguest-7.1.6_NixOS/vboxvideo'
  CC [M]  VBoxGuestR0LibSharedFolders.o
utils.c:1293:21: warning: initialization of 'int (*)(struct inode *, const struct qstr *, struct>
 1293 |     .d_revalidate = vbsf_dentry_revalidate,
      |                     ^~~~~~~~~~~~~~~~~~~~~~
utils.c:1293:21: note: (near initialization for 'vbsf_dentry_ops.d_revalidate')
  LD [M]  vboxsf.o
  MODPOST Module.symvers
  CC [M]  vboxsf.mod.o
  CC [M]  .module-common.o
  LD [M]  vboxsf.ko
  BTF [M] vboxsf.ko
Skipping BTF generation for vboxsf.ko due to unavailability of vmlinux
make[3]: Leaving directory '/build/src/vboxguest-7.1.6_NixOS/vboxsf'
make[2]: Leaving directory '/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modul>
make[1]: Leaving directory '/build/src/vboxguest-7.1.6_NixOS/vboxsf'
=== Building 'vboxvideo' module ===
make[1]: Entering directory '/build/src/vboxguest-7.1.6_NixOS/vboxvideo'
make V= CONFIG_MODULE_SIG= CONFIG_MODULE_SIG_ALL= -C /nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn>
make[2]: Entering directory '/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modu>
make[3]: Entering directory '/build/src/vboxguest-7.1.6_NixOS/vboxvideo'
  CC [M]  hgsmi_base.o
  CC [M]  modesetting.o
  CC [M]  vbox_drv.o
  CC [M]  vbox_fb.o
  CC [M]  vbox_irq.o
  CC [M]  vbox_main.o
  CC [M]  vbox_mode.o
  CC [M]  vbox_ttm.o
  CC [M]  vbva_base.o
  CC [M]  vbox_prime.o
  CC [M]  vbox_hgsmi.o
vbox_drv.c:376:10: error: 'struct drm_driver' has no member named 'date'
  376 |         .date = DRIVER_DATE,
      |          ^~~~
In file included from vbox_drv.c:35:
vbox_drv.h:215:29: error: initialization of 'unsigned int' from 'char *' makes integer from pointer without a cast [-Wint-conversion]
  215 | #define DRIVER_DATE         "20130823"
      |                             ^~~~~~~~~~
vbox_drv.c:376:17: note: in expansion of macro 'DRIVER_DATE'
  376 |         .date = DRIVER_DATE,
      |                 ^~~~~~~~~~~
vbox_drv.h:215:29: note: (near initialization for 'driver.driver_features')
  215 | #define DRIVER_DATE         "20130823"
      |                             ^~~~~~~~~~
vbox_drv.c:376:17: note: in expansion of macro 'DRIVER_DATE'
  376 |         .date = DRIVER_DATE,
      |                 ^~~~~~~~~~~
vbox_drv.h:215:29: error: initializer element is not computable at load time
  215 | #define DRIVER_DATE         "20130823"
      |                             ^~~~~~~~~~
vbox_drv.c:376:17: note: in expansion of macro 'DRIVER_DATE'
  376 |         .date = DRIVER_DATE,
      |                 ^~~~~~~~~~~
vbox_drv.h:215:29: note: (near initialization for 'driver.driver_features')
  215 | #define DRIVER_DATE         "20130823"
      |                             ^~~~~~~~~~
vbox_drv.c:376:17: note: in expansion of macro 'DRIVER_DATE'
  376 |         .date = DRIVER_DATE,
      |                 ^~~~~~~~~~~
make[5]: *** [/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modules/6.14.0/source/scripts/Makefile.build:207: vbox_drv.o] Error 1
make[5]: *** Waiting for unfinished jobs....
make[4]: *** [/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modules/6.14.0/source/Makefile:1994: .] Error 2
make[3]: *** [/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modules/6.14.0/source/Makefile:251: __sub-make] Error 2
make[3]: Leaving directory '/build/src/vboxguest-7.1.6_NixOS/vboxvideo'
make[2]: *** [/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modules/6.14.0/source/Makefile:251: __sub-make] Error 2
make[2]: Leaving directory '/nix/store/1v70gd12v5chh69vqb0ld3xaqaz298sn-linux-6.14-dev/lib/modules/6.14.0/build'
make[1]: *** [/build/src/vboxguest-7.1.6_NixOS/vboxvideo/Makefile-footer.gmk:145: vboxvideo] Error 2
make[1]: Leaving directory '/build/src/vboxguest-7.1.6_NixOS/vboxvideo'
make: *** [Makefile:73: vboxvideo] Error 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7, NixOS, 25.05 (Warbler), 25.05.20250315.c80f6a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source`

### Notify maintainers

@svanderburg 
@FriedrichAltheide 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/393791
