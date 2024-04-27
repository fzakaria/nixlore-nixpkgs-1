From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] xpointerbarrier: 20.07 -> 23.08
Date: Sat, 27 Apr 2024 17:44:24 +0000
Message-ID: <307275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307275
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

New release, move to `by-name`, reformat with `nixfmt-rfc-style`, add updatescript.

### Issue with fetchgit

I'm not sure why fetch with git failing, so I keep `fetchurl` as is.
```console
$ nix-prefetch-git https://www.uninformativ.de/git/xpointerbarrier.git/ --rev v23.08         
Initialized empty Git repository in /run/user/1000/git-checkout-tmp-GjaJwSRG/xpointerbarrier/.git/
fatal: dumb http transport does not support shallow capabilities
fatal: dumb http transport does not support shallow capabilities
Fetching objects: 128, done.
From https://www.uninformativ.de/git/xpointerbarrier
 * [new branch]      main       -> origin/main
 * [new tag]         v16.01     -> v16.01
 * [new tag]         v16.08     -> v16.08
 * [new tag]         v17.09     -> v17.09
 * [new tag]         v17.10     -> v17.10
 * [new tag]         v17.11     -> v17.11
 * [new tag]         v18.06     -> v18.06
 * [new tag]         v20.05     -> v20.05
 * [new tag]         v20.07     -> v20.07
 * [new tag]         v23.05     -> v23.05
 * [new tag]         v23.08     -> v23.08
Unrecognized git object type: tag
Unable to checkout refs/tags/v23.08 from https://www.uninformativ.de/git/xpointerbarrier.git/.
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
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/307275
base-commit: 36134ff4010203894314216675326404fbead273
