From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vendor-reset: unstable-2021-02-16 -> unstable-2024-04-16
Date: Fri, 19 Apr 2024 13:17:42 +0000
Message-ID: <305306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305306
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `vendor-reset` Linux kernel module stopped building as of kernel versions 6.8.1 because `strlcopy` has been removed. An upstream patch fixed this by replacing the only callsite with `strscpy` [^1].

As the patch has already been merged into `master`, I updated the nix package to the latest trunk commit and labeled the version as `unstable-2024-04-16`.

Since the only patch specified in the package has already been merged in late 2022 [^2], we can remove that one as well.

[^1]: https://github.com/gnif/vendor-reset/pull/79
[^2]: https://github.com/gnif/vendor-reset/pull/58

## Description of changes

- Update `vendor-reset` kernel module to v. `unstable-2024-04-16` (i.e. [the current state of `master`](https://github.com/gnif/vendor-reset/commit/084881c6e9e11bdadaf05798e669568848e698a3))
- Remove patch for https://github.com/gnif/vendor-reset/pull/58

A note on my tests:
Since I'm relying on this module myself in my NixOS configuration and building the packages from a local Nixpkgs fork would be rather cumbersome, I only tested the new version through an `overrideAttrs` call in my configuration. I've successfully built the module this way and my AMD Navi 10 card (Radeon RX 5700 XT) successfully resets after shutting down a VM:
```nix
//...
let
  vendor-reset = config.boot.kernelPackages.vendor-reset.overrideAttrs (old: rec {
      version = "unstable-2024-04-16";
  
      src = pkgs.fetchFromGitHub {
        owner = "gnif";
        repo = "vendor-reset";
        rev = "084881c6e9e11bdadaf05798e669568848e698a3";
        hash = "sha256-Klu2uysbF5tH7SqVl815DwR7W+Vx6PyVDDLwoMZiqBI=";
      };
  
      patches = [];
    });

in {
//...
```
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
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/305306
base-commit: 7f62671ffcb37436b3df7d6ae44dfdca9e5a069d
