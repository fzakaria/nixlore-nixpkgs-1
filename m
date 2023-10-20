From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Generate and refine documentation for `lib.customisation`
Date: Fri, 20 Oct 2023 13:38:07 +0000
Message-ID: <262301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262301
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR adds the documentation of the functions defined inside `lib/customisation.nix` into the Nixpkgs manual.

`lib.customisation` provides functions to customise derivation-related functions, derivations and attribute sets. Such functions that shape the Nixpkgs architecture worth to be documented inside the manual.

Cc: @fricklerhandwerk

### Note

- I'm not quite familiar with `makeScope` and `makeScopeWithSplicing'`. Please help check if their types are documented correctly.
- #234651 updates `makeOverridable` to also support builders that accepts function-based attribute recursion. When that one is merged, the type of `makeOverridable` will need to be changed.

  ```diff
  -makeOverridable :: (AttrSet -> A) -> (AttrSet) -> A
  +makeOverridable :: ((AttrSet | (AttrSet -> AttrSet)) -> A) -> (AttrSet | (AttrSet -> AttrSet)) -> A
  ```
### Future work

So far, the `Type:` and `Example:` blocks have to be located in the bottom of the documentation comment, below the description. Adding the `Example:` tag to example code blocks that weaves together with the description is currently not possible.

## Things done

- Built on platform(s)
  - [X] x86_64-linux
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
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/262301
base-commit: 08502bb320b7a74e06fbe4717cfd29089c1a50c9
