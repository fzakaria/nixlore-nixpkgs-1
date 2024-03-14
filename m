From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/lib/make-disk-image.nix: fix to reserve correct number of inodes
Date: Thu, 14 Mar 2024 13:01:29 +0000
Message-ID: <295874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295874
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Fixes #292737.

If disk size computation is set to auto in `nixos/lib/make-disk-image.nix`, it [computes the required space](https://github.com/NixOS/nixpkgs/blob/985140986aa3c543d5ec84afa5c470081ec07b78/nixos/lib/make-disk-image.nix#L474-L490) for the disk image by measuring the closure size that is to be copied onto the image. This computation takes into account the [number of required inodes](https://github.com/NixOS/nixpkgs/blob/985140986aa3c543d5ec84afa5c470081ec07b78/nixos/lib/make-disk-image.nix#L477-L479). However, when creating the disk image, the number of required inodes is not explicitly specified, so that [`mkfs.${fsType}`](https://github.com/NixOS/nixpkgs/blob/985140986aa3c543d5ec84afa5c470081ec07b78/nixos/lib/make-disk-image.nix#L511-L513) uses the default inode ratio (which seems to be 1 inode for every 16384 bytes for `ext4`). This might be too low; see for example the failing example flake given in #292737. In that case, builds may fail with the error `cptofs failed. diskSize might be too small for closure.` during the call to [`cp2fs`](https://github.com/pitkling/nixpkgs/blob/2dbc8f62d8af7a1ab962e4b20d12b25ddcb86ced/nixos/lib/make-disk-image.nix#L516-L521).

Similar issues can appear for fixed, manually set disk sizes (see, e.g., https://github.com/NixOS/nixpkgs/pull/295874#issuecomment-4025136825).

To avoid this, this pull request sets the number of inodes (multiplied with a factor `compute_fudge` that was already used in the storage calculation to add some margin) explicitly during the call to [`mkfs.${fsType}`](https://github.com/NixOS/nixpkgs/blob/985140986aa3c543d5ec84afa5c470081ec07b78/nixos/lib/make-disk-image.nix#L511-L513) using the `-N` flag of `mkfs.ext4`. It also adds some additional logging output concerning the number of calculated inodes.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/295874
base-commit: ae4c3d056ec2c41e293c9f86616c361a151561e7
