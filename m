From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib/attrsets: add `filterAttrsRecursiveCond`
Date: Thu, 08 Aug 2024 23:41:03 +0000
Message-ID: <333323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333323
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds a filtering equivalent to `mapAttrsrecursiveCond`. Like `filterAttrsRecursive`, but allows specifying a condition for whether to continue recursing deeper.

### Name vs path
In an ideal world, `filterAttrsRecursive` and this new function would both take an attr `path` instead of or in addition to an attr `name` in the filter function, like `mapAttrsRecursive` does in its mapper function. However that'd be a breaking change for `filterAttrsRecursive`, and it makes sense for `filterAttrsRecursive` and `filterAttrsRecursiveCond` to use the same signature.

### Test
Added a test to verify the documented example works correctly, this was checked by building `nix-build ./lib/tests/misc.nix`.

### Motivation
I've been experimenting with adding a `definedConfig` output to `lib.evalModules` and was reaching for something like this, to do something like:
```nix
definedOptions =
  filterAttrsRecursiveCond
  (v: ! isOption v)
  (_: opt: opt.isDefined)
  options;
```
Note: the current implementation doesn't fully solve my needs, see [Recurse top-down vs bottom-up](#Recurse-top-down-vs-bottom-up).

I was surprised that it wasn't already in nixpkgs lib, so I figured I'd open a PR.

## Recurse top-down vs bottom-up

`mapAttrsRecursive` only touches the _leaf nodes_ of the attrset. However `filterAttrsRecursive` tests _all_ nodes of the attrset, top-down (walking from the roots/branches down to the leafs).

For my use-case, I really need a bottom-up filter, that also removes empty attrs on the way up. Perhaps this would better be served with a `filterAttrsWith` function that takes a configuration attrset as an argument?

e.g.
```nix
filterAttrsWith =
  {
    recursive ? false,
    topDown ? !bottomUp,
    bottomUp ? false,
    recurseInto ? (as: true),
    predicate ? (n: v: true),
    leafPredicate ? predicate,
    branchPredicate ? predicate,
  }:
  assert assertMsg (!topDown || !bottomUp) "Cannot enable both topDown and bottomUp!";
  # implementation
```
Or, instead of `topDown` and `bottomUp`, we could have an `inPredicate`, `leafPredicate` and `outPredicate`; the "in" and "out" predicates being tested on branch nodes while recursing into and out-of the attrset respectively.
We could probably optimize the eval time by making these predicates nullable.

#### Draft

A draft implementation, optimized for clarity not performance:
```nix
filterAttrsRecursiveWith =
  # TODO: make predicates nullable
  # null predicates will not be tested and are equivalent to (_: _: true)
  {
    # Whether to treat this value as a branch node
    # and recurse into it
    # Attrset -> Bool
    continueRecursing ? _: true,

    # Predicate tested on leaf nodes
    # String -> Any -> Bool
    leafPredicate ? _: _: true,

    # Predicate tested on all nodes before any other filtering
    # String -> Attrset -> Bool
    inPredicate ? _: _: true,

    # Predicate tested on branch nodes after filtering their content
    # String -> Attrset -> Bool
    outPredicate ? _: _: true,
  } @ args:
  set:
  lib.pipe set [
    attrNames
    (lib.concatMap (name:
      let
        value = set.${name};
        filtered = filterAttrsRecursiveWith args value;
      in
      # FIXME: should inPredicate only run on branches or leaves too?
      lib.optional (inPredicate name value) (
        if isAttrs value && continueRecursing value then
          lib.optional (outPredicate name filtered) {
            inherit name;
            value = filtered;
          }
        else
          lib.optional (leafPredicate name value) {
            inherit name value;
          }
      )
    ))
    lib.listToAttrs
  ];
```cc @infinisil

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
GitHub: https://github.com/NixOS/nixpkgs/pull/333323
base-commit: 0048951e7a3eba3dce8bf6ba893390d29375c5d0
