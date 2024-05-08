From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] flac123: 0.0.12 -> 2.1.1, reformat, move to pkgs/by-name
Date: Wed, 08 May 2024 16:47:07 +0000
Message-ID: <310150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310150
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR aims to upgrade the flac123 package, see if it [builds in Darwin](https://hydra.nixos.org/build/257557025#tabs-details) to help achieve ZHF #309482.

Upstream changelog:

> flac123-2.1.1
> 	* fix obscure remote mode bug evinced during testing
>
> flac123-2.1.0
> 	* Remote mode stream destinations changed to stdout and stderr
> 	* --buffer-time option replaces --buffer-size passed to libao driver
>
> flac123-2.0.0
> 	* Code refresh and maintenance
> 	* 24 bit depth support
> 	* 8 bit depth fix with proper wav output on macOS
> 	* pulse is Linux default
> 	* remove LEGACY_FLAC #define
> 	* update --help with modern driver names
> 	* move codebase to github
>
> flac123-0.0.12
> 	* Extended remote spec with V(OLUME) command

## Things done

- Upgrade package
- Reformat using nixfmt-rfc-style
- Tried resulting binary on a directory with FLACs.
- Added myself to maintainers. I'm not an active user to this package but I guess it will need low effort to maintain. Tracking new releases via newreleases.io.
```
 /nix/store/7db1allqhvnpcd34151f41qgq0d77kkn-flac123-2.1.1/bin/flac123 /run/user/1000/mount/music/C*FLAC*/*.flac
flac123 version 2.1.1   'flac123 --help' for more info

Title  : ...
Album  : ...                               Year  : ...
Comment:  ...                              Genre : ...

Playing FLAC stream from 01. - ....flac
16 bit, 44100 Hz, 2 channels, 13933836 total samples, 315.96 total seconds
```
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/310150
base-commit: b3590a77b8b5e67a2bbac22fa4ed50b84ffbef57
