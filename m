From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add stdenv & CC support for Zig
Date: Tue, 30 Jul 2024 20:37:01 +0000
Message-ID: <318034.c2259165685@nixpkgs.nixlore.dev>
In-Reply-To: <318034@nixpkgs.nixlore.dev>
References: <318034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318034#issuecomment-2259165685
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This exposed a bunch of eval failures like `pkgsArocc.ArchiSteamFarm`:
```
$ nix build --no-link -f. pkgsArocc.ArchiSteamFarm
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating derivation 'ArchiSteamFarm-6.0.4.4'
         whose name attribute is located at /home/slyfox/dev/git/nixpkgs-staging/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'ArchiSteamFarm-6.0.4.4'
         at pkgs/stdenv/generic/make-derivation.nix:380:7:
          379|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          380|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          381|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'lib' missing
       at pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix:24:11:
           23|         libPath = lib.makeLibraryPath [
           24|           stdenv.cc.cc.lib
             |           ^
           25|           stdenv.cc.libc
       Did you mean zig?
```
