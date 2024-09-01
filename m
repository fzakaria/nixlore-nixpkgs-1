From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: swaylock-effects
Date: Sun, 01 Sep 2024 19:29:00 +0000
Message-ID: <338879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338879
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *swaylock-effects*

### Build log
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/asg6302fhr0z8b63qc51vl77j2cv9rdw-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/sxrvzv9fxxcisr1zd4jbirvpqbk0zn9h-swaylock-effects-1.7.0.0 --libdir=/nix/store/sxrvzv9fxxcisr1zd4jbirvpqbk0zn9h-swaylock-effects-1.7.0.0/lib --libexecdir=/nix/store/sxrvzv9fxxcisr1zd4jbirvpqbk0zn9h-swaylock-effects-1.7.0.0/libexec --bindir=/nix/store/sxrvzv9fxxcisr1zd4jbirvpqbk0zn9h-swaylock-effects-1.7.0.0/bin --sbindir=/nix/store/sxrvzv9fxxcisr1zd4jbirvpqbk0zn9h-swaylock-effects-1.7.0.0/sbin --includedir=/nix/store/sxrvzv9fxxcisr1zd4jbirvpqbk0zn9h-swaylock-effects-1.7.0.0/include --mandir=/nix/store/sxrvzv9fxxcisr1zd4jbirvpqbk0zn9h-swaylock-effects-1.7.0.0/share/man --infodir=/nix/store/sxrvzv9fxxcisr1zd4jbirvpqbk0zn9h-swaylock-effects-1.7.0.0/share/info --localedir=/nix/store/sxrvzv9fxxcisr1zd4jbirvpqbk0zn9h-swaylock-effects-1.7.0.0/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dpam=enabled -Dgdk-pixbuf=enabled -Dman-pages=enabled
The Meson build system
Version: 1.5.1
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: swaylock
Project version: 1.7.0.0
C compiler for the host machine: gcc (gcc 13.3.0 "gcc (GCC) 13.3.0")
C linker for the host machine: gcc ld.bfd 2.42
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/fcmc82gp5qc0s8qvcw4c0w46c67zd295-pkg-config-wrapper-0.29.2/bin/pkg-config) [1;34m0.29.2
Run-time dependency wayland-client found: YES 1.23.0
Run-time dependency wayland-protocols found: YES 1.36
Did not find CMake 'cmake'
Found CMake: mNO
Build-time dependency wayland-scanner found: mNO (tried pkgconfig)

meson.build:38:18: mERROR: Dependency "wayland-scanner" not found, tried pkgconfig

A full log can be found at /build/source/build/meson-logs/meson-log.txt
```
### Additional context

Not exactly sure what the problem might be, since on first glance it appears that the proper build inputs should be there.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
✖ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.6, NixOS, 24.11 (Vicuna), 24.11.20240828.71e91c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.3`
 - nixpkgs: `/nix/store/887hpp8a2i99n9jjwcvz6qkhhhqsvzkg-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338879
