From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Enable `stdenv` customization through `(buildPython*.override { inherit stdenv; })`
Date: Sat, 02 Dec 2023 21:47:26 +0000
Message-ID: <271762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271762
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Now that https://github.com/NixOS/nixpkgs/pull/366593 has restored the missing `.override` to `buildPythonPackage` and `buildPythonApplication`, this allow specifying the `stdenv` used by the build helpers through `buildPython*.override` (as most build helpers do) instead of passing it directly into `buildPython*`.

The reason to move to `buildPythonPackage.override { stdenv = ...; }` from `buildPythonPackage { stdenv = ...; }` includes:

1. The `buildPython* { inherit stdenv; ...; }` will be impossible/unfeasible when taking fixed-point arguments (`buildPython* (finalAttrs: { ...; })`). `lib.extendMkDerivation` is on its way, but we need a clean ground to integrate it into `buildPython*`.

2. `stdenv` is a dependency `buildPythonPackage` would (directly or indirectly) get from `pkgs` through `callPackage`. It makes better sense to change it through the `.override` attribute provided by `callPackage`.

3. In the future, we could get rid of all the special, impassable arguments, and pass everything properly either into `stdenv.mkDerivation` or through `passthru`. This way, we only need `overrideAttrs` to override attributes, without having to defined special overriders like `overridePythonAttrs` and for each language and framework. `stdenv` could neither be passed into `stdenv.mkDerivation` or through `passthru`, since `stdenv.mkDerivaiton` will add a `stdenv` attribute to the resulting derivation.

For package definition that used to be:
```nix
{
  lib,
  stdenv,
  buildPythonPackage,
  fetchPyPi,
}:
buildPythonPackage rec {
  inherit stdenv;
  pname = "...";
  version = "...";
  src = fetchPypi {
    inherit pname source;
    hash = "...";
  };
}
```
can now become
```nix
{
  lib,
  stdenv,
  buildPythonPackage,
  fetchPyPi,
}:
buildPythonPackage.override { inherit stdenv; } rec {
  pname = "...";
  version = "...";
  src = fetchPypi {
    inherit pname source;
    hash = "...";
  };
}
```
In the future, when `buildPythonPackage` also takes fixed-point arguments, we could write:
```nix
{
  lib,
  stdenv,
  buildPythonPackage,
  fetchPyPi,
}:
buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
  pname = "...";
  version = "...";
  src = fetchPypi {
    inherit (finalAttrs) pname source;
    hash = "...";
  };
})
```
~~This PR depends on #366593.~~
Initial effort for #271387.

## Things done

- Built on platform(s)
  - [X] x86_64-linux (no rebuilds other than `nixos-install-tools`)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [X] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

### Priorities

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/271762
base-commit: 7c3fb253df3e7013361b1086fa1b4bc25b49897b
