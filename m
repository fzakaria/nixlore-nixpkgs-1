From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.*.ghcWithPackages: Fix on darwin
Date: Wed, 11 Jun 2025 15:21:01 +0000
Message-ID: <415434.c2963247811@nixpkgs.nixlore.dev>
In-Reply-To: <415434@nixpkgs.nixlore.dev>
References: <415434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415434#issuecomment-2963247811
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415434`
Commit: `030221d20f944ec7b96787869d04a4c423706e48`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- tests.haskell.ghcWithPackages.hello
- tests.haskell.ghcWithPackages.multiple
- tests.haskell.ghcWithPackages.regression-224542
- tests.haskell.ghcWithPackages.trivial
- tests.haskell.ghcWithPackages.trivial.doc

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- tests.haskell.ghcWithPackages.hello
- tests.haskell.ghcWithPackages.multiple
- tests.haskell.ghcWithPackages.regression-224542
- tests.haskell.ghcWithPackages.trivial
- tests.haskell.ghcWithPackages.trivial.doc

---
### `x86_64-darwin`

  :x: 3 packages failed to build:

- tests.writers.bin.haskell
- tests.writers.path.haskell
- tests.writers.simple.haskell

  :white_check_mark: 30 packages built:

- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.cubical
- agdaPackages.cubical-mini
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- blucontrol
- bluespec
- bluespec.doc
- diagrams-builder
- hledger-check-fancyassertions
- ihaskell
- lambdabot
- lambdabot.data
- lambdabot.doc
- mueval
- nix-script
- tests.haskell.ghcWithPackages.hello
- tests.haskell.ghcWithPackages.multiple
- tests.haskell.ghcWithPackages.regression-224542
- tests.haskell.ghcWithPackages.trivial
- tests.haskell.ghcWithPackages.trivial.doc
- tests.haskell.shellFor
- xmonad-with-packages
- xmonadctl
- yi
- yosys-bluespec

---
### `aarch64-darwin`

  :x: 3 packages failed to build:

- tests.writers.bin.haskell
- tests.writers.path.haskell
- tests.writers.simple.haskell

  :white_check_mark: 30 packages built:

- agda (agdaPackages.agda)
- agdaPackages._1lab
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.cubical
- agdaPackages.cubical-mini
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
- blucontrol
- bluespec
- bluespec.doc
- diagrams-builder
- hledger-check-fancyassertions
- ihaskell
- lambdabot
- lambdabot.data
- lambdabot.doc
- mueval
- nix-script
- tests.haskell.ghcWithPackages.hello
- tests.haskell.ghcWithPackages.multiple
- tests.haskell.ghcWithPackages.regression-224542
- tests.haskell.ghcWithPackages.trivial
- tests.haskell.ghcWithPackages.trivial.doc
- tests.haskell.shellFor
- xmonad-with-packages
- xmonadctl
- yi
- yosys-bluespec

---

Not sure about the test failures for writers on darwin. They fail like this now:
```
[1 of 2] Compiling Main             ( tmp.hs, tmp.o )
[2 of 2] Linking tmp
/nix/store/ynr834xys8hi30qp4phbahg8c5ddkkfz-cctools-binutils-darwin-1010.6/bin/strip: error: '/nix/store/gaa2w118lnza82hlf848a012hxgwlrch-test-writers-haske>
```
Where previously they failed with the same `pkgroot` error as the other stuff.
