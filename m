From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openrazer
Date: Thu, 27 Mar 2025 09:45:23 +0000
Message-ID: <393664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393664
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nixos-rebuild` with
```nix
hardware.openrazer.enable = true;
```
in your nix configuration

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/293611006

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/8bx4y3ischbinfzvj0164pv890zg2m8c-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16 SHELL=/nix/store/58br4vk3q5akf4g8lx0pqzfhn47k3j8d-bash-5.2p37/bin/bash ARCH=x86_64 CROSS_COMPILE= KBUILD_OUTPUT=/nix/store/rwcvf81jhh3b3nn04an7nqpp11fncba7-linux-6.14.0-dev/lib/modules/6.14.0-cachyos/build KERNELDIR=/nix/store/rwcvf81jhh3b3nn04an7nqpp11fncba7-linux-6.14.0-dev/lib/modules/6.14.0-cachyos/build

:: Compiling OpenRazer kernel modules
========================================
make -C /nix/store/rwcvf81jhh3b3nn04an7nqpp11fncba7-linux-6.14.0-dev/lib/modules/6.14.0-cachyos/build M=/build/source/driver modules
make[1]: Entering directory '/nix/store/rwcvf81jhh3b3nn04an7nqpp11fncba7-linux-6.14.0-dev/lib/modules/6.14.0-cachyos/build'
make[2]: Entering directory '/build/source/driver'
  CC [M]  razerkbd_driver.o
  CC [M]  razercommon.o
  CC [M]  razerchromacommon.o
  CC [M]  razermouse_driver.o
  CC [M]  razerkraken_driver.o
  CC [M]  razeraccessory_driver.o
razermouse_driver.c: In function 'find_mouse':
razermouse_driver.c:4555:65: error: passing argument 3 of 'device_find_child' from incompatible pointer type [-Wincompatible-pointer-types]
 4555 |     dev = device_find_child(&m_intf->dev, (void *)hid_bus_type, dev_is_on_bus);
      |                                                                 ^~~~~~~~~~~~~
      |                                                                 |
      |                                                                 int (*)(struct device *, void *)
In file included from /nix/store/rwcvf81jhh3b3nn04an7nqpp11fncba7-linux-6.14.0-dev/lib/modules/6.14.0-cachyos/source/include/linux/usb.h:19,
                 from /nix/store/rwcvf81jhh3b3nn04an7nqpp11fncba7-linux-6.14.0-dev/lib/modules/6.14.0-cachyos/source/include/linux/usb/input.h:9,
                 from razermouse_driver.c:10:
/nix/store/rwcvf81jhh3b3nn04an7nqpp11fncba7-linux-6.14.0-dev/lib/modules/6.14.0-cachyos/source/include/linux/device.h:1101:49: note: expected 'device_match_t' {aka 'int (*)(struct device *, const void *)'} but argument is of type 'int (*)(struct device *, void *)'
 1101 |                                  device_match_t match);
      |                                  ~~~~~~~~~~~~~~~^~~~~
make[4]: *** [/nix/store/rwcvf81jhh3b3nn04an7nqpp11fncba7-linux-6.14.0-dev/lib/modules/6.14.0-cachyos/source/scripts/Makefile.build:207: razermouse_driver.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/rwcvf81jhh3b3nn04an7nqpp11fncba7-linux-6.14.0-dev/lib/modules/6.14.0-cachyos/source/Makefile:2002: .] Error 2
make[2]: *** [/nix/store/rwcvf81jhh3b3nn04an7nqpp11fncba7-linux-6.14.0-dev/lib/modules/6.14.0-cachyos/source/Makefile:251: __sub-make] Error 2
make[2]: Leaving directory '/build/source/driver'
make[1]: *** [/nix/store/rwcvf81jhh3b3nn04an7nqpp11fncba7-linux-6.14.0-dev/lib/modules/6.14.0-cachyos/source/Makefile:251: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/rwcvf81jhh3b3nn04an7nqpp11fncba7-linux-6.14.0-dev/lib/modules/6.14.0-cachyos/build'
make: *** [Makefile:38: driver] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.7-cachyos, NixOS, 25.05 (Warbler), 25.05.20250322.1e5b653`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/fnc4632ncr5k5la19gp2gb255dx8pi9x-source`

### Notify maintainers

@evanjs @Lucus16 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/393664
