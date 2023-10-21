From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] `qemu-utils`: reduce build closure size
Date: Sat, 21 Oct 2023 17:03:38 +0000
Message-ID: <262579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262579
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Like #251046, but an extra step smaller by omitting many build dependencies from the `qemu` input.

- qemu-utils: Rename parameter to qemu

  Allows overriding without prior knowledge of which qemu package attribute name is the default.

- qemu-utils: Use smaller qemu_test as input

  1823 -> 990 derivations in the build closure.

  This saves rebuilds and makes qemu-utils less susceptible to build errors.

  qemu_test and qemu_utils both need network- and disk-related functionality, so they should be a good match.

**Alternative I rejected**

I have considered an alternate solution to my problem. The NixOS test framework would tell `make-disk-image.nix` to use its `virtualisation.qemu`, so that `qemu-utils` isn't needed at all, but this would cause images to be rebuilt when switching to the interactive driver, which uses a fancier `qemu` with graphical dependencies, etc. I consider this to be too magical and a place for heisenbugs to hide. [Code](https://github.com/NixOS/nixpkgs/compare/master...hercules-ci:nixpkgs:nixos-test-disk-image-reuse-qemu) for posterity.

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - Tested with `nixosTests.gitlab` after setting `virtualisation.writableStore = true;` so that `qemu-utils` is used.
  - `nix-store -qR $(nix-instantiate -A nixosTests.gitlab) | grep gtk` (`gtk-doc` is expected; `gtk+` would not be)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262579
base-commit: 71ef7ea8fe2aff7c21cf2e7ec7283a4276a2f366
