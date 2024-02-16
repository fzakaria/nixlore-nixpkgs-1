From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: cog: 0.8.1 -> 0.18.2
Date: Fri, 16 Feb 2024 21:38:50 +0000
Message-ID: <289385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289385
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
```
error: builder for '/nix/store/mb3cd0nhbhhkkjzz3s2l24rxx050waah-cog-0.18.2.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > mesonConfigurePhase flags: --prefix=/nix/store/kfg4w9n7yrwc38jih0malgz20hpng3y0-cog-0.18.2 --libdir=/nix/store/kfg4w9n7yrwc38jih0malgz20hpng3y0-cog-0.18.2/lib --libexecdir=/nix/store/kfg4w9n7yrwc38jih0malgz20hpng3y0-cog-0.18.2/libexec --bindir=/nix/store/kfg4w9n7yrwc38jih0malgz20hpng3y0-cog-0.18.2/bin --sbindir=/nix/store/kfg4w9n7yrwc38jih0malgz20hpng3y0-cog-0.18.2/sbin --includedir=/nix/store/kfg4w9n7yrwc38jih0malgz20hpng3y0-cog-0.18.2/include --mandir=/nix/store/kfg4w9n7yrwc38jih0malgz20hpng3y0-cog-0.18.2/share/man --infodir=/nix/store/kfg4w9n7yrwc38jih0malgz20hpng3y0-cog-0.18.2/share/info --localedir=/nix/store/kfg4w9n7yrwc38jih0malgz20hpng3y0-cog-0.18.2/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain
       > The Meson build system
       > Version: 1.3.1
       > Source dir: /build/source
       > Build dir: /build/source/build
       > Build type: native build
       > Project name: cog
       > Project version: 0.18.2
       > C compiler for the host machine: gcc (gcc 13.2.0 "gcc (GCC) 13.2.0")
       > C linker for the host machine: gcc ld.bfd 2.40
       > Host machine cpu family: x86_64
       > Host machine cpu: x86_64
       > Found pkg-config: YES (/nix/store/knxv5h4hsh86c649rabd6dqfd97kwp5d-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency wpe-webkit-2.0 found: NO (tried pkgconfig and cmake)
       > Run-time dependency wpe-webkit-1.1 found: NO (tried pkgconfig and cmake)
       > Run-time dependency wpe-webkit-1.0 found: NO (tried pkgconfig and cmake)
       >
       > meson.build:110:4: ERROR: Problem encountered: WPE WebKit not found
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/mb3cd0nhbhhkkjzz3s2l24rxx050waah-cog-0.18.2.drv'.
```
@matthewbauer do you know by chance if we need to package wpe-webkit or if it should be included in libwpe?

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/289385
base-commit: 5863c27340ba4de8f83e7e3c023b9599c3cb3c80
