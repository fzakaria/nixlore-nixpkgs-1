From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] `buildPythonPackage` , `buildPythonApplication`: take `installCheck`-related attributes directly
Date: Tue, 02 Jul 2024 19:13:00 +0000
Message-ID: <324124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This draft PR enables `buildPythonPackage` and `buildPythonApplicaiton` to directly take the `installCheck`- related attribute instead of specifying it using `check`- associated arguments.

Following the community consensus to merge `lib.extendMkDerivation`, there are ongoing efforts to make `buildPythonPackage` and `buildPythonApplication` take  fixed-point arguments (`(finalAttrs: { })`) and supports the unified overrider `<pkg>.overrideAttrs`.

As the finalAttrs are provided by stdenv.mkDerivation, it contains `doInstallCheck` and `installCheckInputs` instead of `doCheck` and `checkInput`. Should `buildPythonPackage` continues to take only the `checkPhase`-related arguments and map them to the `installCheckPhase`-related ones, it creates inconsistency between the specification and reference of the same attribute.

For example, with fixed-point arguments and `overrideAttrs`, there will be package definitions like:
```nix
{
  buildPythonPackage
}:
buildPythonPackage (finalAttrs: {
  doCheck = false;
  checkInputs = lib.optionals finalAttrs.doInstallCheck [
    # installCheckInputs elements
  ];
  passthru = {
    tests = {
      python-check = finalAttrs.finalPackage.overrideAttrs {
        doInstallCheck = true;
      };
    };
  };
});
```
This PR will also fulfill the to-do stated in [the `mk-python-derivation` comment](https://github.com/NixOS/nixpkgs/blob/2d49e5c54ef320820066a3269321dc21957cdb99/pkgs/development/interpreters/python/mk-python-derivation.nix#L340) to deprecate the use of `checkPhase` to specify `installCheckPhase`, and use `installCheckPhase` directly.

This PR depends on
- #379637

which is a staging change.

After the depending PR merged and this PR rebased, it should create only a few rebuilds.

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/324124
base-commit: 88a0763bd35e97e3cef2bb4ce03860880b00a7aa
