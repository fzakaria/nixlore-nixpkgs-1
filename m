From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `haskellPackages.cabal-install` on `haskell-updates`
Date: Sat, 20 Jul 2024 23:10:21 +0000
Message-ID: <328765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328765
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```
nix build nixpkgs/haskell-updates#haskellPackages.cabal-install 
```
fails to build

### Build log
```
[ 11 of 141] Compiling Distribution.Client.Glob ( src/Distribution/Client/Glob.hs, dist/build/Distribution/Client/Glob.o, dist/build/Distribution/Client/Glob.dyn_o )

src/Distribution/Client/Glob.hs:24:1: error:
    Could not find module ‘Distribution.Simple.Glob.Internal’
    Perhaps you meant
      Distribution.Simple.GHC.Internal
      Distribution.Simple.GHC.Internal
      Distribution.Simple.Program.Internal (needs flag -package-id Cabal-3.10.3.0)
    Use -v (or `:set -v` in ghci) to see a list of the files searched for.
   |
24 | import Distribution.Simple.Glob.Internal
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
[ 12 of 141] Compiling Distribution.Client.Haddock ( src/Distribution/Client/Haddock.hs, dist/build/Distribution/Client/Haddock.o, dist/build/Distribution/Client/Haddock.dyn_o )
```
and
```
src/Distribution/Client/Errors.hs:861:21: error: [GHC-76037]
    Not in scope: type constructor or class ‘VerboseException’
    |
861 | instance Exception (VerboseException CabalInstallException) where
    |                     ^^^^^^^^^^^^^^^^

src/Distribution/Client/Errors.hs:862:23: error: [GHC-76037]
    Not in scope: type constructor or class ‘VerboseException’
    |
862 |   displayException :: VerboseException CabalInstallException -> [Char]
    |                       ^^^^^^^^^^^^^^^^

src/Distribution/Client/Errors.hs:863:21: error: [GHC-76037]
    Not in scope: data constructor ‘VerboseException’
    |
863 |   displayException (VerboseException stack timestamp verb cabalInstallException) =
    |                     ^^^^^^^^^^^^^^^^

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328765
