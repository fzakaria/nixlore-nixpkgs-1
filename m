From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hledger: doesn't build in haskell-updates
Date: Sat, 25 Jan 2025 07:56:14 +0000
Message-ID: <376607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376607
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

In `haskell-updates` branch, `nix-build -A haskellPackages.hledger-lib` fails with:
```
megaparsec >=7.0.0 && <9.7
```
The reason is that hledger-lib depends on "megaparsec" but megaparsec is at version 9.7 in this branch and hledger-lib requires a version strictly lower than that. Even though `hackage-packages.nix` indicates that megaparsec is at version 9.6.1:
```nix
{
  "megaparsec" = callPackage
    ({ mkDerivation, base, bytestring, case-insensitive, containers
     , criterion, deepseq, mtl, parser-combinators, scientific, text
     , transformers, weigh
     }:
     mkDerivation {
       pname = "megaparsec";
       version = "9.6.1";
     });
}
```
`configuration-ghc-9.8.x` overrides that:
```nix
{
  megaparsec = doDistribute self.megaparsec_9_7_0;
}
```
### Notify maintainers

@NixOS/haskell

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376607
