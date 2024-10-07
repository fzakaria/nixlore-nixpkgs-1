From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] mtdutils: 2.2.0 -> 2.2.1, patch mount.ubifs
Date: Mon, 07 Oct 2024 03:36:59 +0000
Message-ID: <347005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347005
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge request bumps mtdutils from version 2.2.0 to 2.2.1, cleans up the nix file, and patches a hardcoded `/bin/mount` path in `mount.ubifs` (closes: https://github.com/NixOS/nixpkgs/issues/346710).

[Changes from 2.2.0 to 2.2.1:](https://lists.infradead.org/pipermail/linux-mtd/2024-September/106193.html)

Fixes:
  - fectest: Fix time formatting with _TIME_BITS=64 on 32-bit system
  - also check for static libuuid
  - mkfs.ubifs: Clear direct_write property when closing target
  - mkfs.ubifs: Initialize 'cipher_name' as NULL
  - mkfs.ubifs: Fix wrong xattr entry type
  - mkfs.ubifs: Fix incorrect dir size calculation in encryption scenario
  - mkfs.ubifs: Close libubi in error handling paths
  - mkfs.ubifs: Fix missed closing out_fd
  - mkfs.ubifs: Fix memleak for 'output' in error paths

Changes:
  - libubi: ubi_update_start: slightly improve documentation
  - fs-tests: integck: Refactor: split out common remount logic
  - fs-tests: integck: Refactor: split out common remount logic
  - Extract list implementation to common lib and add list_sort support
  - Extract rbtree implementation to common lib

## Things done

- Built on platform(s)
  - [X] x86_64-linux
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
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/347005
base-commit: dbddb7982786880db5849eef097107bceef1b165
