From: "Nekanu" <Nekanu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tuxedo-keyboard-6.10.6-3.2.14
Date: Sat, 31 Aug 2024 08:17:32 +0000
Message-ID: <338574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338574
X-GitHub-Login: Nekanu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `tuxedo-keyboard`

### Build log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/0s2c0i5y3czvl62xs6ziqyj91gwl3zj4-source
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
build flags: SHELL=/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash KDIR=/nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/build
make -C /nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/build M=/build/source modules
make[1]: Entering directory '/nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/build'
  CC [M]  /build/source/./src/tuxedo_keyboard.o
In file included from /build/source/./src/tuxedo_keyboard.c:21:
/build/source/./src/tuxedo_keyboard_common.h:64:6: warning: no previous prototype for 'sparse_keymap_report_known_event' [-Wmissing-prototypes]
   64 | bool sparse_keymap_report_known_event(struct input_dev *dev, unsigned int code,
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  CC [M]  /build/source/./src/clevo_wmi.o
/build/source/./src/clevo_wmi.c:58:5: warning: no previous prototype for 'clevo_wmi_interface_method_call' [-Wmissing-prototypes]
   58 | int clevo_wmi_interface_method_call(u8 cmd, u32 arg, union acpi_object **result_value)
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  CC [M]  /build/source/./src/clevo_acpi.o
/build/source/./src/clevo_acpi.c:82:5: warning: no previous prototype for 'clevo_acpi_interface_method_call' [-Wmissing-prototypes]
   82 | int clevo_acpi_interface_method_call(u8 cmd, u32 arg, union acpi_object **result_value)
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/./src/clevo_acpi.c:140:6: warning: no previous prototype for 'clevo_acpi_notify' [-Wmissing-prototypes]
  140 | void clevo_acpi_notify(struct acpi_device *device, u32 event)
      |      ^~~~~~~~~~~~~~~~~
/build/source/./src/clevo_acpi.c:189:10: error: 'struct acpi_driver' has no member named 'owner'
  189 |         .owner = THIS_MODULE,
      |          ^~~~~
In file included from /nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/source/include/linux/printk.h:6,
                 from /nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/source/include/linux/kernel.h:31,
                 from /build/source/./src/clevo_acpi.c:20:
/nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/source/include/linux/init.h:180:21: error: initialization of 'const struct acpi_device_id *' from incompatible pointer type 'stru>
  180 | #define THIS_MODULE (&__this_module)
      |                     ^
/build/source/./src/clevo_acpi.c:189:18: note: in expansion of macro 'THIS_MODULE'
  189 |         .owner = THIS_MODULE,
      |                  ^~~~~~~~~~~
/nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/source/include/linux/init.h:180:21: note: (near initialization for 'clevo_acpi_driver.ids')
  180 | #define THIS_MODULE (&__this_module)
      |                     ^
/build/source/./src/clevo_acpi.c:189:18: note: in expansion of macro 'THIS_MODULE'
  189 |         .owner = THIS_MODULE,
      |                  ^~~~~~~~~~~
cc1: some warnings being treated as errors
make[3]: *** [/nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/source/scripts/Makefile.build:244: /build/source/./src/clevo_acpi.o] Error 1
make[2]: *** [/nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/source/Makefile:1934: /build/source] Error 2
make[1]: *** [/nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/source/Makefile:240: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/fl1f0n8k4wa11wq636ms6gb7jf8cymd5-linux-6.10.6-dev/lib/modules/6.10.6/build'
make: *** [Makefile:29: all] Error 2
```
### Additional context

I am using flakes and nixos-unstable.
Options declared here -> [nixos/devices/opportunity/hardware.nix](https://gitlab.com/Nekanu/nixos-config/-/blob/a8452c8248e77a0ad2fee3b387bce54686233447/nixos/devices/opportunity/hardware.nix)

### Notify maintainers

@blanky0230

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nekanu@opportunity ····················································································  ⏱ 4s 
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.9, NixOS, 24.11 (Vicuna), 24.11.20240714.693bc46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/iqxdbcjlg9wx8gdc8bdhy9nsd5imcbjp-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338574
