From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] binwalk: 2.4.3 -> 3.1.0
Date: Thu, 21 Nov 2024 20:46:11 +0000
Message-ID: <357991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357991
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Complete re-write in Rust!
- Significantly faster
- Far fewer false positives
- Support for many more file extractors

What's Changed

- Add Dockerfile by @banditopazzo in https://github.com/ReFirmLabs/binwalk/pull/683
- Add support for windows compilation by @ElonGaties in https://github.com/ReFirmLabs/binwalk/pull/689
- main loop refactor: remove redundant queue and no active waiting for results by @banditopazzo in https://github.com/ReFirmLabs/binwalk/pull/690
- Update Dockerfile build dependency install gcc by @kimasplund in https://github.com/ReFirmLabs/binwalk/pull/693
- Edit README.md to be neater and added .gitattributes by @ultimateshadsform in https://github.com/ReFirmLabs/binwalk/pull/696
- dependencies/readme.md: Fix typo by @braillescreen in https://github.com/ReFirmLabs/binwalk/pull/698
- add basic LUKS header support by @nmatt0 in https://github.com/ReFirmLabs/binwalk/pull/699
- Mem cleanup by @devttys0 in https://github.com/ReFirmLabs/binwalk/pull/700
- github workflows: first quality check by @banditopazzo in https://github.com/ReFirmLabs/binwalk/pull/701
- Lint fixes by @devttys0 in https://github.com/ReFirmLabs/binwalk/pull/705
- add github workflow lint check by @banditopazzo in https://github.com/ReFirmLabs/binwalk/pull/706
- Fixed docker issues by @devttys0 in https://github.com/ReFirmLabs/binwalk/pull/707
- Tplink fw rtos sig by @devttys0 in https://github.com/ReFirmLabs/binwalk/pull/709
- Added BIN firmware header signature by @devttys0 in https://github.com/ReFirmLabs/binwalk/pull/710
- Removed unwrap() from code examples by @devttys0 in https://github.com/ReFirmLabs/binwalk/pull/711
- Added support for Autel encoded firmware by @devttys0 in https://github.com/ReFirmLabs/binwalk/pull/712
- Ntfs support by @devttys0 in https://github.com/ReFirmLabs/binwalk/pull/720
- Apfs support by @devttys0 in https://github.com/ReFirmLabs/binwalk/pull/721
- Btrfs support by @devttys0 in https://github.com/ReFirmLabs/binwalk/pull/723
- extractors/common: support Chroot path on windows by @135e2 in https://github.com/ReFirmLabs/binwalk/pull/726
- Wince by @devttys0 in https://github.com/ReFirmLabs/binwalk/pull/727
- Full search by @devttys0 in https://github.com/ReFirmLabs/binwalk/pull/728

Full Changelog: https://github.com/ReFirmLabs/binwalk/compare/v2.3.4...v3.1.0

closes https://github.com/NixOS/nixpkgs/issues/350300

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/357991
base-commit: 2d7c55054ac0993d1792a115791dc707805c4469
