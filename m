From: "nothingmuch" <nothingmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: system76 kernel module since 6.12
Date: Mon, 09 Dec 2024 04:53:51 +0000
Message-ID: <363458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363458
X-GitHub-Login: nothingmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. [`hardware.system76.enableAll = true;`](https://github.com/NixOS/nixos-hardware/blob/a8dd1b21995964b115b1e3ec639dd6ce24ab9806/system76/default.nix#L9)
2. `nixos-rebuild build`

## Build log

Build Log
nix log /nix/store/ypkfd4nqs1v7vm9lxcyl50w0dpfyvf0j-system76-module-1.0.16-6.12.drv:
```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/ypkfd4nqs1v7vm9lxcyl50w0dpfyvf0j-system76-module-1.0.16-6.12.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/hzshnr6nhpdiz6rgqabsp620r5iqlw0h-source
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
build flags: SHELL=/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37/bin/bash KERNEL_DIR=/nix/store/902bzwz4xbna79rs9hs6v0vjyylrdar9-linux-6.12-dev/lib/modules/6.12.0/build
make -C "/nix/store/902bzwz4xbna79rs9hs6v0vjyylrdar9-linux-6.12-dev/lib/modules/6.12.0/build" M="/build/source" modules
make[1]: Entering directory '/nix/store/902bzwz4xbna79rs9hs6v0vjyylrdar9-linux-6.12-dev/lib/modules/6.12.0/build'
  CC [M]  /build/source/system76.o
In file included from /build/source/system76.c:110:
/build/source/system76_hwmon.c:24:5: warning: this use of "defined" may not be portable [-Wexpansion-to-defined]
   24 | #if S76_HAS_HWMON
      |     ^~~~~~~~~~~~~
/build/source/system76_hwmon.c:24:5: warning: this use of "defined" may not be portable [-Wexpansion-to-defined]
/build/source/system76_hwmon.c:24:5: warning: this use of "defined" may not be portable [-Wexpansion-to-defined]
/build/source/system76.c: In function 's76_probe':
/build/source/system76.c:210:58: error: passing argument 2 of 'wmi_install_notify_handler' from incompatible pointer type [-Werror=incompatible-pointer-types]
  210 |         err = wmi_install_notify_handler(S76_EVENT_GUID, s76_wmi_notify, NULL);
      |                                                          ^~~~~~~~~~~~~~
      |                                                          |
      |                                                          void (*)(u32,  void *) {aka void (*)(unsigned int,  void *)}
In file included from /build/source/system76.c:25:
/nix/store/902bzwz4xbna79rs9hs6v0vjyylrdar9-linux-6.12-dev/lib/modules/6.12.0/source/include/linux/acpi.h:404:60: note: expected 'wmi_notify_handler' {aka 'void (*)(union acpi_object *>
  404 |                                         wmi_notify_handler handler, void *data);
      |                                         ~~~~~~~~~~~~~~~~~~~^~~~~~~
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/902bzwz4xbna79rs9hs6v0vjyylrdar9-linux-6.12-dev/lib/modules/6.12.0/source/scripts/Makefile.build:229: /build/source/system76.o] Error 1
make[2]: *** [/nix/store/902bzwz4xbna79rs9hs6v0vjyylrdar9-linux-6.12-dev/lib/modules/6.12.0/source/Makefile:1936: /build/source] Error 2
make[1]: *** [/nix/store/902bzwz4xbna79rs9hs6v0vjyylrdar9-linux-6.12-dev/lib/modules/6.12.0/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/902bzwz4xbna79rs9hs6v0vjyylrdar9-linux-6.12-dev/lib/modules/6.12.0/build'
make: *** [Makefile:5: all] Error 2
```
## Additional context

`git bisect run nix build /etc/nixos/#nixosConfigurations.$(hostname).config.system.build.toplevel  --no-write-lock-file --override-input nixpkgs path:/home/user/code/github.com/NixOS/nixpkgs/` blames a7c029235d39456ff4305dffcb91711af27520a3

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 24.11 (Vicuna), 24.11.20241109.76612b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/0sxsfzswhjck7f4sbsvznz285s4i7y64-source`

## Notify maintainers

@khumba

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/363458
