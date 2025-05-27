From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.buildPackages.clippy
Date: Tue, 27 May 2025 16:48:41 +0000
Message-ID: <374230.c2913276399@nixpkgs.nixlore.dev>
In-Reply-To: <374230@nixpkgs.nixlore.dev>
References: <374230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374230#issuecomment-2913276399
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build due to an infinate rec.
```
       … while evaluating derivation 'libiconv-arm64-apple-darwin-109'
         whose name attribute is located at /nix/store/zxdp3r7mnikb6mjs8d8fl92d25j6p6c4-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildInputs' of derivation 'libiconv-arm64-apple-darwin-109'
         at /nix/store/zxdp3r7mnikb6mjs8d8fl92d25j6p6c4-source/pkgs/stdenv/generic/make-derivation.nix:535:13:
          534|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          535|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          536|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       … while evaluating list element at index 0

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'atf-arm64-apple-darwin-0.23'
         whose name attribute is located at /nix/store/zxdp3r7mnikb6mjs8d8fl92d25j6p6c4-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'stdenv' of derivation 'atf-arm64-apple-darwin-0.23'
         at /nix/store/zxdp3r7mnikb6mjs8d8fl92d25j6p6c4-source/pkgs/stdenv/generic/make-derivation.nix:517:21:
          516|               ];
          517|             inherit stdenv;
             |                     ^
          518|

       … while calling the 'getAttr' builtin
         at <nix/derivation-internal.nix>:50:17:
           49|     value = commonAttrs // {
           50|       outPath = builtins.getAttr outputName strict;
             |                 ^
           51|       drvPath = strict.drvPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'stdenv-darwin'
         whose name attribute is located at /nix/store/zxdp3r7mnikb6mjs8d8fl92d25j6p6c4-source/pkgs/stdenv/generic/default.nix:105:17

       … while evaluating attribute 'defaultNativeBuildInputs' of derivation 'stdenv-darwin'
         at /nix/store/zxdp3r7mnikb6mjs8d8fl92d25j6p6c4-source/pkgs/stdenv/generic/default.nix:151:11:
          150|           shell
          151|           defaultNativeBuildInputs
             |           ^
          152|           defaultBuildInputs

       error: infinite recursion encountered
```
