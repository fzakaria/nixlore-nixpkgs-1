From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_haskell_generic-builder:_fix_issues_with_GHC=5F?= =?utf-8?q?PACKAGE=5FPATH_in_checkPha=E2=80=A6?=
Date: Thu, 23 May 2024 21:00:41 +0000
Message-ID: <311912.c2128010834@nixpkgs.nixlore.dev>
In-Reply-To: <311912@nixpkgs.nixlore.dev>
References: <311912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311912#issuecomment-2128010834
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs master branch 

```
{ pkgs ? import (builtins.fetchTarball
    #"https://github.com/yaitskov/nixpkgs/archive/a9936a04bf9e3041ff972ddf69a47a519b1da6d9.tar.gz"
  "https://github.com/yaitskov/nixpkgs/archive/ac5cb0b650c56e0ca4e7427d5db221c11bd7190c.tar.gz"

) {
}
}:
let
  inherit (pkgs) lib;
  hp = pkgs.haskell.packages.ghc98; 
  haskellOverlays = [
    (hf: hp: {
      doctest = hp.dctest;
    })
  ];

  hp2 = hp.override(old: {
    overrides =
      builtins.foldl' pkgs.lib.composeExtensions old.overrides haskellOverlays;
  });

  sourceRegexes = [
    ".*"
  ];

  foo = (
    (hp2.callCabal2nix "foo" (lib.sourceByRegex ./. sourceRegexes) {})).overrideAttrs(oa:
      {  }
    );
in
{ inherit foo;
}

```

```
nix-build
```

>        error: attribute 'dctest' missing
> 
>        at /home/dan/demo/nix/ghc9.10/default.nix:16:17:
> 
>            16|       doctest = hp.dctest;
> 

nixpkgs master branch with cherry picked PR: 

```
{ pkgs ? import (builtins.fetchTarball
    "https://github.com/yaitskov/nixpkgs/archive/a9936a04bf9e3041ff972ddf69a47a519b1da6d9.tar.gz"
) {
}
}:
let
  inherit (pkgs) lib;
  hp = pkgs.haskell.packages.ghc98; 
  haskellOverlays = [
    (hf: hp: {
      doctest = hp.dctest;
    })
  ];

  hp2 = hp.override(old: {
    overrides =
      builtins.foldl' pkgs.lib.composeExtensions old.overrides haskellOverlays;
  });

  sourceRegexes = [
    ".*"
  ];

  foo = (
    (hp2.callCabal2nix "foo" (lib.sourceByRegex ./. sourceRegexes) {})).overrideAttrs(oa:
      {  }
    );
in
{ inherit foo;
}

```

```
nix-build
```

> Running phase: buildPhase
> Preprocessing library for doctest-0.22.2..
> Building library for doctest-0.22.2..
> [ 1 of 21] Compiling Imports          ( src/Imports.hs, dist/build/Imports.o, dist/build/Imports.dyn_o )
> [ 2 of 21] Compiling GhcUtil          ( src/GhcUtil.hs, dist/build/GhcUtil.o, dist/build/GhcUtil.dyn_o )
> [ 3 of 21] Compiling Language.Haskell.GhciWrapper ( src/Language/Haskell/GhciWrapper.hs, dist/build/Language/Haskell/GhciWrapper.o, dist/build/Language/Haskell/GhciWrapper.dyn_o )
>
