From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] buildPython*: restructure in preparation for fixed-point argument support and `overridePythonAttrs` deprecation
Date: Wed, 22 Jan 2025 20:28:56 +0000
Message-ID: <375921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375921
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR restructures the expression layout to prepare for implementing the fixed-point attribute support (#271387) and the transition from `overridePythonAttrs` to `overrideAttrs` (#376372). #271387 depends on #271762, which might need additional discussion and consensus. This PR makes it easier to proceed with #376372 simultaneously.

The only part of this PR that touches the programming logic is to use `drv.disabled` (from `<pkg>.passthru`) instead of `attrs.disabled` (from the `buildPython*` arguments) to determine whether to throw the interpreter-unsupported error. This is necessary for transferring to `lib.extendMkDerivation`, as `transformDrv` must be independent of the build-helper arguments.

Please consider reviewing this PR commit-by-commit, as the total diff might not be intuitive to read after formatting.

#### How the layout changes

Before:
```nix
# buildPython*.override set pattern
{
  lib,
  python,
  hooks,
}:

let
  argument-independent-utils = "..."; # <---

  cleanAttrs = lib.flip removeAttrs [
    "..."
  ];
in

# buildPython* arguments
{
  name,
  pyproject,
  ...
}@attrs:

let
  argument-dependent-utils = "...";

  # The result Python package
  self = toPythonModule (
    stdenv.mkDerivation (
      cleanAttrs attrs
      // {
        # Phases
      }
    )
  );
in
extendDerivation (
  disabled -> throw "${name} not supported for interpreter ${python.executable}"
) { } self
```
After this PR:
```nix
# buildPython*.override set pattern
{
  lib,
  python,
  hooks,
}:

let
  argument-independent-utils = "...";

  cleanAttrs = lib.flip removeAttrs [
    "..."
  ];
in

# buildPython* arguments
{
  name,
  pyproject,
  ...
}@attrs:

let
  # The result Python package
  self = stdenv.mkDerivation (
    finalAttrs:
    let
      argument-dependent-utils = "..."; # <---
    in
    cleanAttrs attrs
    // {
      # Phases
    }
  )
);

  # This derivation transformation function must be independent to `attrs`
  # for fixed-point arguments support in the future.
  transformDrv =
    drv:
    extendDerivation (
      drv.disabled
      -> throw "${lib.removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
    ) { } (toPythonModule drv);
in
transformDrv self
```
After adopting `lib.extendMkDerivation` (#271387)
```nix
# buildPython*.override set pattern
{
  lib,
  python,
  stdenv,
  hooks,
}:

let
  argument-independent-utils = "...";
in

lib.extendMkDerivation {
  constructDrv = stdenv.mkDerivation;

  excludeDrvArgNames = [
    "..."
  ];

  extendDrvArgs =
    finalAttrs:
    # buildPython* arguments
    {
      name,
      pyproject,
      ...
    }@attrs:

    let
      argument-dependent-utils = "..."; # <---
    in
    {
      # Phases
    };

  transformDrv =
    drv:
    extendDerivation (
      drv.disabled
      -> throw "${lib.removePrefix namePrefix drv.name} not supported for interpreter ${python.executable}"
    ) { } (toPythonModule drv);
}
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
GitHub: https://github.com/NixOS/nixpkgs/pull/375921
base-commit: 982cfd538a70271cdee0ee7ad457633cf1444eec
