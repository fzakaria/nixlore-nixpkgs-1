From: "deviantsemicolon" <deviantsemicolon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xone
Date: Wed, 13 Mar 2024 20:26:41 +0000
Message-ID: <295708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295708
X-GitHub-Login: deviantsemicolon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build xone

### Build log
```

nix log /nix/store/cbcv9vfynssj9bl0mrxr5zggj9c8rr8m-xone-0.3.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/cbcv9vfynssj9bl0mrxr5zggj9c8rr8m-xone-0.3.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/sxvbr4xpsz2w9zd2mxqsdxl3zkcz6wfi-source
source root is /build/source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/15qds5bbdym41di9g70krvi9d4wjbqyx-kernel-6.3.patch
patching file bus/bus.c
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: SHELL=/nix/store/4vzal97iq3dmrgycj8r0gflrh51p8w1s-bash-5.2p26/bin/bash -C /nix/store/q3k5l3bf08s4wa5im3lj63vivqj4ml4y-linux-6.8-dev/lib/modules/6.8.0-zen1/build M=\$\(sourceRoot\) VERSION=0.3>
make: Entering directory '/nix/store/q3k5l3bf08s4wa5im3lj63vivqj4ml4y-linux-6.8-dev/lib/modules/6.8.0-zen1/build'
  CC [M]  /build/source/transport/wired.o
  LD [M]  /build/source/xone-wired.o
  CC [M]  /build/source/transport/dongle.o
/build/source/transport/dongle.c:970:10: error: 'struct usb_driver' has no member named 'drvwrap'
  970 |         .drvwrap.driver.shutdown = xone_dongle_shutdown,
      |          ^~~~~~~
/build/source/transport/dongle.c:970:36: error: initialization of 'const struct attribute_group **' from incompatible pointer type 'void (*)(struct device *)' [-Werror=incompatible-pointer-types]
  970 |         .drvwrap.driver.shutdown = xone_dongle_shutdown,
      |                                    ^~~~~~~~~~~~~~~~~~~~
/build/source/transport/dongle.c:970:36: note: (near initialization for 'xone_dongle_driver.dev_groups')
cc1: some warnings being treated as errors
make[2]: *** [/nix/store/q3k5l3bf08s4wa5im3lj63vivqj4ml4y-linux-6.8-dev/lib/modules/6.8.0-zen1/source/scripts/Makefile.build:243: /build/source/transport/dongle.o] Error 1
make[1]: *** [/nix/store/q3k5l3bf08s4wa5im3lj63vivqj4ml4y-linux-6.8-dev/lib/modules/6.8.0-zen1/source/Makefile:1919: /build/source] Error 2
make: *** [/nix/store/q3k5l3bf08s4wa5im3lj63vivqj4ml4y-linux-6.8-dev/lib/modules/6.8.0-zen1/source/Makefile:240: __sub-make] Error 2
make: Leaving directory '/nix/store/q3k5l3bf08s4wa5im3lj63vivqj4ml4y-linux-6.8-dev/lib/modules/6.8.0-zen1/build'
lines 1-32/32 (END)

```
### Additional context

### Notify maintainers

@rhysmdnz

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.9-zen1, NixOS, 24.05 (Uakari), 24.05.20240309.3030f18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/nra828scc8qs92b9pxra5csqzffb6hpl-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295708
