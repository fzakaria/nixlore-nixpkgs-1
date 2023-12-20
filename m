From: "tamara-schmitz" <tamara-schmitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] update hardened profile to new recommendations
Date: Wed, 20 Dec 2023 07:38:18 +0000
Message-ID: <275579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275579
X-GitHub-Login: tamara-schmitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Update the hardened profile to be up-to-date with current Linux kernel patches and arguments:

- remove SLAB_DEBUG options that would leak kernel pointers, remove SLAB_DEBUG from the kernel
- enable zeroing of all SLAB / SLUB allocations just as is the case on the Android kernel
- disable vsyscall and debugfs

Most changes are in the command line parameters only to allow runtime changes if desired.

Proposals from https://madaidans-insecurities.github.io/guides/linux-hardening.html?#boot-parameters were taken and evaluated. I read the kernel documentaion and mailing list discussions for each change.

Please read the detailed commit message.

Addresses issue #90704

## Things done

- Built on platform(s)
  - [X] x86_64-linux -> Booted a non-graphical machine with running software
  - [ ] aarch64-linux -> no but most devices have their own kernel images anyway. the hardened profile was always x86_64 focused. (comment if you have ideas on how to change this)
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files. Booted the kernel with the configuration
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
GitHub: https://github.com/NixOS/nixpkgs/pull/275579
base-commit: 30b34ac00788d0dce98a992b6d92779b9eb6bc19
