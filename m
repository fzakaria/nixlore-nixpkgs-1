From: "chaserhkj" <chaserhkj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: behavior of drvAttr on runCommand-based trivial builders
Date: Tue, 25 Jun 2024 10:41:24 +0000
Message-ID: <322373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322373
X-GitHub-Login: chaserhkj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Currently, a part of `runCommand`-based trivial builders take an argument `drvAttr`, which is the attributes to pass to the underlying call to `stdenv.mkDerivation`. However, not all attributes passed this way will behave the same as them in `mkDerivation`. This is because `runCommand` [sets] `buildCommand` to be picked up by `$stdenv/setup` to override default generic build procedures. This will in turn [deactivate] all build phases defined in `$stdenv/setup`. This causes a number of `mkDerivation` configurations to stop work from `drvAttr`, to name a few:

- `setupHook` breaks since it is exported to `nix-support/setup-hook` in `fixupPhase`
- `propagated(Native)BuildInputs` no longer propagate since the propagated dependencies are passed to dependents via `nix-support/propagated-...` exported in `fixupPhase` as well

IMO this behavior is acceptable since it is ill-defined to fit the single incoming script into any of the phases. But this is definitely something that needs better documentation. Currently, the way that the [documentation] mentions `drvAttr` kind of implies that all attribute fields will work as expected.

This is mostly relevant when a trivial package needs to export some environment variables. This is typically done through a setup hook in nixpkgs. But neither setting `setupHook` or pulling in a setup hook from another package as propagated dependency will work with the trivial builders (unless the caller explicitly calls the setup.sh functions in `runCommand` body, which, again, needs documentation). I encountered this issue myself when trying to package a OpenSCAD library.

[sets]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/trivial-builders/default.nix#L68
[deactivate]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1598
[documentation]: https://nixos.org/manual/nixpkgs/stable/#trivial-builder-runCommand

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322373
