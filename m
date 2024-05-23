From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell_generic-builder:_fix_issues_with_GHC=5F?= =?utf-8?q?PACKAGE=5FPATH_in_checkPha=E2=80=A6?=
Date: Thu, 23 May 2024 20:36:54 +0000
Message-ID: <311912.c2127977506@nixpkgs.nixlore.dev>
In-Reply-To: <311912@nixpkgs.nixlore.dev>
References: <311912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311912#issuecomment-2127977506
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Cherry picking this onto master results into overlays are ignored.
> 
> Can you maybe double check that or maybe share an example with error message? That sounds quite implausible.

Following default.nix should fail because happy derivation has a typo, but it doesn't 
nix-build behaves just like overlay is missing.
If you comment nixpkgs tar url and uncomment master one then nix-build fails as expected.
I know it sounds impossible because the patch just unset bash var and nix code is not affected.

```
{ pkgs ? import (builtins.fetchTarball
  "https://github.com/yaitskov/nixpkgs/archive/3c0914d2240c88bf60c9474f0f2e15e5911e1678.tar.gz"
  #"https://github.com/NixOS/nixpkgs/archive/37de455272d619d1aab9b6de567de3b3aac32aa3.tar.gz"
) {
}
}:
let
  inherit (pkgs) lib;
  inherit (pkgs.haskell.lib) dontCheck dontHaddock ;

  my = drv: dontHaddock (dontCheck (drv.overrideAttrs(oa: { })));

hp = pkgs.haskell.packages.ghc98; 
  haskellOverlays = [
    (hf: hp: {
      happy = my hp.happyyy;
    })
  ];

  hp2 = hp.override(old: {
    overrides =
      builtins.foldl' pkgs.lib.composeExtensions old.overrides haskellOverlays;
  });

  sourceRegexes = [
    ".*"
  ];

  foo = (enableSharedExecutables
    (hp2.callCabal2nix "foo" (lib.sourceByRegex ./. sourceRegexes) {})).overrideAttrs(oa:
      {  }
    );
in
{ inherit foo;
}

```
