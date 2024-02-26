From: "TheMaxMur" <TheMaxMur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: switcheroo-control-2.6
Date: Mon, 26 Feb 2024 00:57:10 +0000
Message-ID: <291457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291457
X-GitHub-Login: TheMaxMur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Flake update nixpkgs-unstable cbc4211f0afffe6dfd2478a62615dd5175a13f9a -> 73de017ef2d18a04ac4bfd0c02650007ccb31c2a
2. nixos-rebuild switch

### Build log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/ygiyq09c7j0kdsy5q2mm4w9fvqdlc2z8-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/unittest_inspector.py
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
mesonConfigurePhase flags: --prefix=/nix/store/dcsa0qsfdbmiiw5ja0pmapqxbpd3kd3a-switcheroo-control-2.6 --libdir=/nix/store/dcsa0qsfdbmiiw5ja0pmapqxbpd3kd3a-switcheroo-control-2.6/lib --libexecdir=/nix/store/dcsa0qsfdbmiiw5ja0pmapqxbpd3kd3a-switcheroo-control-2.6/libexec --bindir=/nix/store/dcsa0qsfdbmiiw5ja0pmapqxbpd3kd3a-switcheroo-control-2.6/bin --sbindir=/nix/store/dcsa0qsfdbmiiw5ja0pmapqxbpd3kd3a-switcheroo-control-2.6/sbin --includedir=/nix/store/dcsa0qsfdbmiiw5ja0pmapqxbpd3kd3a-switcheroo-control-2.6/include --mandir=/nix/store/dcsa0qsfdbmiiw5ja0pmapqxbpd3kd3a-switcheroo-control-2.6/share/man --infodir=/nix/store/dcsa0qsfdbmiiw5ja0pmapqxbpd3kd3a-switcheroo-control-2.6/share/info --localedir=/nix/store/dcsa0qsfdbmiiw5ja0pmapqxbpd3kd3a-switcheroo-control-2.6/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dsystemdsystemunitdir=/nix/store/dcsa0qsfdbmiiw5ja0pmapqxbpd3kd3a-switcheroo-control-2.6/etc/systemd/system -Dhwdbdir=/nix/store/dcsa0qsfdbmiiw5ja0pmapqxbpd3kd3a-switcheroo-control-2.6/etc/udev/hwdb.d
The Meson build system
Version: 1.3.2
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: switcheroo-control
Project version: 2.6
C compiler for the host machine: gcc (gcc 13.2.0 "gcc (GCC) 13.2.0")
C linker for the host machine: gcc ld.bfd 2.40
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/492n7ylp2f9zn0k3vghv1snypgkzznc5-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency glib-2.0 found: NO (tried pkgconfig)

meson.build:20:7: ERROR: Dependency "glib-2.0" not found, tried pkgconfig

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```
### Additional context

Package switcheroo-control-2.6 cannot find dependencies: cmake & glib-2.0 >= 2.56.0 on nixos-unstable channel.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.5, NixOS, 24.05 (Uakari), 24.05.20240223.cbc4211`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291457
