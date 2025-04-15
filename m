From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] treewide: drop uses of `libsoup_2_4` where possible
Date: Tue, 15 Apr 2025 07:07:10 +0000
Message-ID: <398783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398783
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/360897

This is a batch of all the `libsoup_2_4` drops that are not viable to do bit by bit.

The lack of `libsoup_2_4` can be checked using https://gitlab.com/K900/nix-closure-thingy

Currently, this is a draft. There is various things that should happen before this is merged:
- [x] `wxGTK32`, `wxpython`: https://github.com/NixOS/nixpkgs/pull/398405, https://github.com/NixOS/nixpkgs/issues/369710
- [x] `gupnp-igd`, `libnice`: https://github.com/NixOS/nixpkgs/pull/395063
- [x] `ostree`: fixed on master, https://github.com/NixOS/nixpkgs/pull/302813
- [x] `libmateweather`: https://github.com/NixOS/nixpkgs/pull/398828
- [x] `dleyna`: https://github.com/NixOS/nixpkgs/pull/400157
- [ ] ~~`libchamplain`: https://github.com/NixOS/nixpkgs/pull/399078~~
- [x] `dino`: https://github.com/NixOS/nixpkgs/pull/398018
- [x] treewide: replace uses of `webkitgtk_4_0` with `webkitgtk_4_1` where possible: https://github.com/NixOS/nixpkgs/pull/398999
- [x] `telepathy-gabble`: drop: https://github.com/NixOS/nixpkgs/pull/400308
- [ ] ~~`farstream`: drop (this is optional, and can happen on master)~~ not needed, works with gupnp-igd_1_6

This is a draft until at least the big things are merged into `libsoup-updates` branch.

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/398783
base-commit: afb0a60daca50160bda57f405f37494c92c292f0
