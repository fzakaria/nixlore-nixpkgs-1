From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `finalAttrs` everywhere / generic `makeOverridable`
Date: Tue, 14 Jan 2025 21:55:37 +0000
Message-ID: <373867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373867
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, many packages produced with wrappers around `stdenv.mkDerivation` (like `buildRustPackage`) effectively cannot be overridden. See, for example, ["Is it possible to override cargoSha256 in buildRustPackage?"](https://discourse.nixos.org/t/is-it-possible-to-override-cargosha256-in-buildrustpackage/4393/3) on the NixOS Discourse instance.

I believe this is a significant issue with the Nixpkgs APIs, especially since it makes it impossible to apply many sorts of (even trivial) overrides and patches to packages without forking Nixpkgs or vendoring the relevant package definitions. I would like _any_ solution to this problem, even an imperfect one, to be made available as soon as possible.

There have been many attempts to fix this, which have (to date) all failed due to reviews not being performed, bikeshedding, or UX issues. Many current attempts have been stalled for more than two years. Something has to change.

Fixing this issue would fix issues like #107070.

# Proposed solutions

## Individual-`finalAttrs`

In this approach, an individual helper like `buildRustPackage` is extended to support overlay-style attributes (`finalAttrs`), introduced in #119942. This seems to be the preferred approach at the moment (e.g., https://github.com/NixOS/nixpkgs/pull/194475#issuecomment-2295342521), with some implementations even being merged.

Note that this approach seems to have fairly serious developer experience issues: @amesgen "ran into difficult-to-debug 'infinite recursion' errors when trying to refactor" `buildRustPackage` to support the `finalAttrs` style (https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1041442238).

Examples:
- #382550
- #194475
- #179392
- #354999
- #330589
- #359573
- #352466

## Generic-`finalAttrs`

Alternatively, a higher-level helper which enables defining `finalAttrs`-style `stdenv.mkDerivation` wrappers with a standard interface can be introduced, and then the "Individual-`finalAttrs`" approach can be implemented in terms of that new helper.

Example:
- #234651

## Individual-override-attribute

In this approach, a helper like `buildRustPackage` is extended so that the returned packages include a new attribute (like `overrideRust`) which acts like `overrideAttrs` but for the `buildRustPackage` arguments rather than the `stdenv.mkDerivation` arguments.

This is the approach taken historically by e.g. the Nixpkgs Python tooling, which provides an `overridePythonAttrs` attribute on Python packages.

Example:
- #288430

## Generic-override-attribute

Alternatively, a higher-level helper which enables defining "Individual-override-attribute" functions can be introduced. Like "Generic-`finalAttrs`", this makes it possible to implement the "Individual-override-attribute" approach with the new helper.

Example:
- #288431

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373867
