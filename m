From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages.gi-gtk: Re-enable parallel building
Date: Wed, 18 Sep 2024 05:01:47 +0000
Message-ID: <342719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342719
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for merging into the `haskell-updates` branch (PR #339272).

1. Moves `disableParallelBuilding` function into `pkgs.haskell.lib`.
2. Removes application of `disableParallelBuilding` to `gi-gtk`. Not because the [GHC bug](https://gitlab.haskell.org/ghc/ghc/-/issues/23392) is fixed, but because a [workaround](https://github.com/haskell-gi/haskell-gi/commit/5d36c122e0b261bc3362e084cd857328b255a675) was added to [haskell-gi 0.26.10](https://hackage.haskell.org/package/haskell-gi-0.26.10/changelog) so that it won't generate code which triggers the failure.

Tested building (`x86_64-linux`) of:
 - [x] `haskellPackages.gi-gtk` (still takes about 15 minutes to build though)
 - [x] `haskellPackages.raaz` (derivation unchanged)
 - [x] `haskell.packages.ghc98.gi-gtk`
 - [x] `haskell.packages.ghc910.gi-gtk`
 - [ ] `pkgsCross.ghcjs.haskellPackages.reflex-dom`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/342719
base-commit: e0580b2ad455af0c0c0310ae1e264fb5a5b1c11a
