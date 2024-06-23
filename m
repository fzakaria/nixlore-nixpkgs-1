From: "FraGag" <FraGag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] slade, sladeUnstable: Fix and update
Date: Sun, 23 Jun 2024 23:42:37 +0000
Message-ID: <322061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322061
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`slade` and `sladeUnstable` currently fail to build following the update of `wxGTK32` from 3.2.4 to 3.2.5 because they apply a patch to `wxGTK32` that fails to apply on 3.2.5. `slade` currently points at SLADE 3.2.5, which contains a fix for the breaking change in `wxGTK32`, making the patch no longer necessary. `sladeUnstable` however is on an earlier version that doesn't have the fix yet. For consistency, this PR updates both packages to the [latest release](https://github.com/sirjuddington/SLADE/releases/tag/3.2.6) and the latest Git commit, respectively.

SLADE 3.2.6 starts using `wxWebRequest`, which is an optional feature in `wxGTK32` that needs to be enable at configure time. I noticed that `golly` enabled it with an override, but in this PR, I enabled the feature in `wxGTK32` directly, in order to reduce the number of variations of `wxGTK32` that need to be built. According to `nix store diff-closures`, this change increases the size of `wxGTK32` by 134.3 KiB. If this is undesirable, let me know and I'll adjust the PR.

This replaces #278799.

## Things done

- Built on platform(s)
  - [x] x86_64-linux (didn't build all downstream dependencies of `wxGTK32`)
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
  - I tried, but it takes a long time and I had some failures due to running out of disk space.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

cc @abbradar, @ertes (package maintainers)

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/322061
base-commit: 51efc5d161941d71b08965300809cf58972ffbcf
