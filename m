From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox*: fix collisions due to identical `binaryName`
Date: Mon, 11 Mar 2024 12:48:27 +0000
Message-ID: <294971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294971
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All `nixpkgs` Firefox builds are built with the same `binaryName`, and as a result these packages collide when installing the unwrapped packages, or even in the case of the wrapped packages, although the `nameSuffix` is set differently for `firefox-beta`, `firefox-devedition`, and `firefox-esr-115`, inside of the wrapper a `".${binaryName}-wrapper"` file is created, and _these_ still collide with one another.

In NixOS, this is not an issue because its call to `buildEnv` allows collisions, but in the case of Home Manager, its call to `buildEnv` does not, and so one cannot install multiple versions of these packages at the same time:
```
error: builder for '/nix/store/anwr04997ywn8qm1f2mcwav0d1qip8f5-home-manager-path.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/in499wgsizvkzdvvrkykycvx7f0cq5dw-firefox-124.0b5/bin/.firefox-wrapped' and `/nix/store/zc4zrgmr1r2csm8xcwnlbvmmyrf6220z-firefox-123.0/bin/.firefox-wrapped'
       For full logs, run 'nix log /nix/store/anwr04997ywn8qm1f2mcwav0d1qip8f5-home-manager-path.drv'.
error: 1 dependencies of derivation '/nix/store/f06n5k5xr69bl54cfm4v98pxacciifn3-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i1mfkn07ryf4j1cpkh6flj3sak2iwdwi-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/aws7kf1a5jd129j4alj71mc8x7vlbs5x-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x8yvvb6kxp32pplclxk6wkiam7gcbz65-nixos-system-guru-23.11.20240301.79baff8.drv' failed to build
```
The `-bin` variants already have different binary names, as Mozilla builds them with different binary names, and thus for them these collisions don't occur.

Should the release notes include a note about the changed binary names?

## Description of changes

I have adjusted the `nixpkgs` builds of Firefox to use different binary names.

## Things done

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/294971
base-commit: 0b44cacaf3c428949ef9e949088e046cb0118540
