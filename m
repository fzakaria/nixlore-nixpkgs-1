From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agrep: fix build failure
Date: Sat, 11 May 2024 23:22:47 +0000
Message-ID: <310847.rc1597520754@nixpkgs.nixlore.dev>
In-Reply-To: <310847.rc1597453708@nixpkgs.nixlore.dev>
References: <310847@nixpkgs.nixlore.dev> <310847.rc1597453708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310847#discussion_r1597520754
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/agrep/default.nix b/pkgs/tools/text/agrep/default.nix
> @@ -1,33 +1,41 @@
> [...]
> +    sha256 = "sha256-2J4bw5BVZgTEcIn9IuD5Q8/L+8tldDbToDefuxDf85g=";
>    };
> 
> -  # Related: https://github.com/Wikinaut/agrep/pull/11
> -  prePatch = lib.optionalString (stdenv.hostPlatform.isMusl || stdenv.isDarwin) ''
> -    sed -i '1i#include <sys/stat.h>' checkfil.c newmgrep.c recursiv.c
> -  '';
> +  nativeBuildInputs = [ gcc ];

this error is due to removing
```
makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
```
arguments passed to make on the command line over-ride the definitions in the Makefile. not all stdenv use gcc as the default compiler.

FWIW, the patch below fixes the build for me on master.

agrep.diff
```diff
diff --git a/pkgs/tools/text/agrep/default.nix b/pkgs/tools/text/agrep/default.nix
index 39de33badd77..4b79fb2f2546 100644
--- a/pkgs/tools/text/agrep/default.nix
+++ b/pkgs/tools/text/agrep/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation {
   };
 
   # Related: https://github.com/Wikinaut/agrep/pull/11
-  prePatch = lib.optionalString (stdenv.hostPlatform.isMusl || stdenv.isDarwin) ''
+  prePatch = ''
     sed -i '1i#include <sys/stat.h>' checkfil.c newmgrep.c recursiv.c
   '';
   installPhase = ''
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
     install -Dm 444 docs/* -t "$out/doc"
   '';
 
-  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" "CC+=-std=c89" ];
 
   meta = with lib; {
     description = "Approximate grep for fast fuzzy string searching";
```
