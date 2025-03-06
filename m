From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] lib.attrsets.recurse: init
Date: Thu, 06 Mar 2025 23:45:29 +0000
Message-ID: <387760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387760
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds `lib.attrsets.recurse` function (based on `mapAttrsRecursiveCond`) that performs graph traversal on nested attribute sets and allows converting other functions like `mapAttrs`, `concatMapAttrs`, `mapAttrsToList`, etc, to recursive versions.

It also updates `mapAttrsRecursiveCond` and `filterAttrsRecursive` implementations to use `recurse`. In particular, this allows reusing `filterAttrs` for recursive implementation and should benefit from https://github.com/NixOS/nixpkgs/pull/345547.

See also #237776

Supersedes #221608 (`lib.{collect',flattenAttrs}` can be implemented using `attrsets.recurse`). E.g.
```nix
lib.attrsets.recurse lib.concatMapAttrs
  (_: v: v != { })
  (p: v: { ${lib.concatStringsSep "/" p} = v; })
  { a = 1; b.c.d = 2; x.y = { }; }
⇒ { a = 1; "b/c/d" = 2; "x/y" = { }; }
```
```nix
concatMapAttrsToList = f: attrs: builtins.concatMap (name: f name attrs.${name}) (builtins.attrNames attrs)
lib.attrsets.recurse concatMapAttrsToList
  (_: v: v != { })
  (path: value: [{ inherit path value; }])
  { a = 1; b.c.d = 2; x.y = { }; }
⇒ [
    { path = [ "a" ]; value = 1; }
    { path = [ "b" "c" "d" ]; value = 2; }
    { path = [ "x" "y" ]; value = { }; }
  ]
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/387760
base-commit: 399359196502b86ea34eb7fb74867a0d2bf30ba5
