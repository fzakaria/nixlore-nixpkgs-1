From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] hdf5_1_10: enable cpp support
Date: Wed, 27 Nov 2024 08:58:24 +0000
Message-ID: <359531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359531
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stumbled upon this while packaging [HLIBpro](https://www.hlibpro.com/). As far as I can tell, only `rPackages.Rhdf5lib` and `python3Packages.fenics` depend on `hdf5_1_10`. `Rhdf5lib` already overrides to add `--enable-cxx` so there is no rebuild, and `fenics` seems to work fine after the change (ran `nix build .#nixosTests.fenics`).

Ambivalent whether this package should be kept at all (e.g. https://github.com/NixOS/nixpkgs/pull/298462), for what it's worth
```nix
pkgs.hdf5.overrideAttrs rec {
  version = "1.10.11";
  src = pkgs.fetchFromGitHub {
    owner = "HDFGroup";
    repo = "hdf5";
    rev = "hdf5-${builtins.replaceStrings ["."] ["_"] version}";
    hash = "sha256-hOhdOHmnY6K9xLp70jSRkN27H5BZWGiacM0UaI57vAg=";
  };
}
```
works for me and builds faster too. Of course, there's no guarantee this will continue working as the builds diverge.

cc @jiegec @jbedo @LeSuisse

  :white_check_mark: 6 packages built:

- hdf5_1_10
- hdf5_1_10.dev
- python311Packages.fenics
- python311Packages.fenics.dist
- python312Packages.fenics
- python312Packages.fenics.dist

https://github.com/NixOS/nixpkgs/blob/6665c7402996c8ee043f7604cc96b27bed698baf/pkgs/development/r-modules/default.nix#L1811-L1817

https://github.com/NixOS/nixpkgs/blob/4633a7c72337ea8fd23a4f2ba3972865e3ec685d/pkgs/top-level/python-packages.nix#L4484-L4486

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/359531
base-commit: 75bbe5108df73f2cc6e55c9e8532ff0dbc55b153
