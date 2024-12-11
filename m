From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildNimPackage: explicitly-recursive attrsets aren't passed the actual derivation
Date: Wed, 11 Dec 2024 18:11:24 +0000
Message-ID: <364302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364302
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

In a definition such as
```nix
buildNimPackage (final: {
  # ...
})
```
`final` is the attrset passed to `mkDerivation`, rather than the actual derivation.

## Steps To Reproduce

N/A

## Expected behavior

Having a fixpoint over the actual derivation is the convention in nixpkgs builders, and enables defining attributes (such as `passthru.tests.*`) which themselves depend on the (built) derivation.

## Additional context

Discovered while trying to package Nim software and attempting to add tests.

## Notify maintainers

@ehmry

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364302
