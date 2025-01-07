From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] WIP: mkPackage: init
Date: Tue, 07 Jan 2025 00:17:51 +0000
Message-ID: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR experiments with possible improvements or alternatives to mkDerivation

current state:
- verbose
- `finalAttrs`-centric/fixed-point-centric (currently it supports only that)
  - not sure what the performance costs are
- defined in terms of "layers of transformation"
  - every layer can be overridden without needing to care about ordering
  - currently every layer's final state is available instead of just `finalAttrs` (aka. `layer0Attrs`)
- currently `finalAttrs` IS the `finalPackage` (since the creation of the attrs required to qualify as a derivation is just the last "layer of transformation")
- by default only certain values are converted to shell variables
  - this is arbitrary, but contains most things used by stdenv
- you now override package inputs through `.overrideAttrs` instead of `.override`
  - this means you don't need to worry about `callPackage` pulling in unwanted stuff that has a name clash with your input anymore
- exposes `finalAttrs.__pkgs`, which was the package-set `mkPackage` was taken from.
  - very useful in the `overrideAttrs` case where we want to use the package's `build` `host` and `target` and not ours (whatever it might be).
  - can be overridden, but probably shouldn't be
- not part of `stdenv` (unlike the actual `stdenv.mkDerivation`)
  - but coupled with it by having a default `stdenv = __pkgs.stdenv` value.
  - this way stdenv is easily overridable


Related: https://github.com/NixOS/nix/issues/9701
Related: https://github.com/NixOS/nixpkgs/pull/234651

---
GitHub: https://github.com/NixOS/nixpkgs/pull/371613
base-commit: e5b47e167ad5663297ad6c139476ad58259bfa64
