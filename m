From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] buildRustPackage: refactor to support finalAttrs pattern
Date: Sun, 10 Nov 2024 14:10:46 +0000
Message-ID: <354999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354999
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll rebase onto staging once this PR is reviewed.

Supersedes https://github.com/NixOS/nixpkgs/pull/194475
Supersedes https://github.com/NixOS/nixpkgs/pull/288430
Supersedes https://github.com/NixOS/nixpkgs/pull/340798

Related:
- https://github.com/NixOS/nixpkgs/pull/331398 (not perfect, IMO)
- https://github.com/NixOS/nixpkgs/pull/359573 (made by me, very similar)
- https://github.com/NixOS/nixpkgs/pull/370232 (has `.overridePythonAttrs` to also worry about...)
- (partially) https://github.com/NixOS/nixpkgs/pull/353526

This PR refactors the `buildRustPackage` wrapper around `mkDerivation` to support the `finalAttrs` pattern better.

A non-goal was having 0 rebuilds.
The rebuilds are because of more attrs actually being passed to `mkDerivation`, improving overridability without having to add an extra `.overrideRustAttrs` utility, which would complicate things a lot.

---

Other than just being able to do something like
```nix
rustPlatform.buildRustPackage (finalAttrs: {
  a = finalAttrs.cargoHash;
  b = finalAttrs.cargoDeps;
  c = finalAttrs.doCheck
})
```
you'll also be able to override derivations much easier:
```nix
foo.overrideAttrs {
  ...
  cargoHash = "...";
}
```
`cargoLock` is something that can only be inside `passthru`, since it can't be converted to a string.
Because of this, the input `cargoLock` is moved to `passthru.cargoLock`.
This means overriding is a bit painful, but at least it's possible.
```nix
foo.overrideAttrs (finalAttrs: prevAttrs: {
  passthru = prevAttrs.passthru or {} // {
    cargoLock = {
      lockfile = ./new-Cargo.lock;
    };
  };
})
```
This means that to override a package that uses `cargoLock` to use `cargoHash`, you will need to set `passthru.cargoLock` to null:
```nix
drv.overrideAttrs (prevAttrs: {
  cargoHash = "...";
  passthru = prevAttrs.passthru or {} // {
    cargoLock = null
  };
})
```
You may also just override `cargoDeps` directly, like you would have done before this PR
```nix
drv.overrideAttrs {
  cargoDeps = ...;
}
```
---
Note:

I dislike the following function pattern:
`{ name ? "default", ... }@attrs: args // { inherit name; } // modifiedAttrs`

I used the following instead:
`attrs: defaultValues // lib.removeAttrs attrs namesToDelete // modifiedAttrs`

This means that we lose the `functionArgs` information, but I think the current version is more readable.
Also `functionArgs` only makes sense if the input to `buildRustPackage` is not a function-recursive attrset.

---

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/354999
base-commit: ed2e09372383fd2d33d192c1e453f0b8f6902613
