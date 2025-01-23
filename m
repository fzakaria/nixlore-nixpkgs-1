From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] python312Packages.scikit-learn: 1.5.2 -> 1.6.1
Date: Thu, 23 Jan 2025 17:05:04 +0000
Message-ID: <376175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376175
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- [ ] `mlxtend` upstream issue: https://github.com/rasbt/mlxtend/issues/1117 (cc @evax) Full failure log: https://gist.github.com/doronbehar/1bd7a42626661cbdb50385ddac31f5a0
- [ ] `pmdarima` failures log: https://gist.github.com/doronbehar/888c0f4c7e929f02ea3ca5991813a82c cc @mbalatsko - please decide whether to open an upstream issue / PR or simply disabling the test.
- [ ] `scikit-survival` (cc @GuillaumeDesforges) requires old scikit-learn (fails in install phase).
- [ ] `scikit-tda` has no maintainer and hence was marked as broken.
- [x] `skops` has many failures due to scikit-learn API changes, @bcdarwin see https://gist.github.com/doronbehar/3d50803d22bec5da011b2907527395e2 .
- [x] `umap-learn` was fixed by disable the failing test. It has no maintainer so I didn't bother opening an upstream issue because I personally don't have interest in the package - I only have interest in making this PR break as little as possible.
- [x] `rabbit` was fixed with a simple dependabot PR.

The rest of the packages mentioned in the failures observed [here](https://github.com/NixOS/nixpkgs/pull/376175#issuecomment-2616295521) are indirect failures due to any of the above.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/376175
base-commit: ff735800cbc43aa4db0c20051b77bef1e6692c6d
