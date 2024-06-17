From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpng: fix build on FreeBSD
Date: Mon, 17 Jun 2024 06:34:13 +0000
Message-ID: <318172.rc1642251123@nixpkgs.nixlore.dev>
In-Reply-To: <318172.rc1642206197@nixpkgs.nixlore.dev>
References: <318172@nixpkgs.nixlore.dev> <318172.rc1642206197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318172#discussion_r1642251123
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpng/default.nix b/pkgs/development/libraries/libpng/default.nix
> @@ -22,6 +22,12 @@ in stdenv.mkDerivation (finalAttrs: {
> [...]
>    postPatch = whenPatched "gunzip < ${patch_src} | patch -Np1";
> 
> +  # feenableexcept is locked behind BSD_VISIBLE on FreeBSD, but enabling it
> +  # messes up basically everything else. Just punt on implicit declarations.
> +  env.CFLAGS = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
> +    -Wno-implicit-function-declaration
> +  '';
> +

nice work.

alternatively:
```diff
diff --git a/pkgs/development/libraries/libpng/default.nix b/pkgs/development/libraries/libpng/default.nix
index 4a8c52ae279d..11e3fb31604f 100644
--- a/pkgs/development/libraries/libpng/default.nix
+++ b/pkgs/development/libraries/libpng/default.nix
@@ -20,7 +20,11 @@ in stdenv.mkDerivation (finalAttrs: {
     url = "mirror://sourceforge/libpng/libpng-${finalAttrs.version}.tar.xz";
     hash = "sha256-alygZSOSotfJ2yrltAIQhDwLvAgcvUEIJasAzFnxSmw=";
   };
-  postPatch = whenPatched "gunzip < ${patch_src} | patch -Np1";
+  postPatch = whenPatched "gunzip < ${patch_src} | patch -Np1"
+  + lib.optionalString stdenv.isFreeBSD ''
+
+    sed -i 1i'int feenableexcept(int __mask);' contrib/libtests/pngvalid.c
+  '';
 
   outputs = [ "out" "dev" "man" ];
   outputBin = "dev";
```
works too with no rebuilds (the extra \n before sed is required as to not end up an argument to patch). tho perhaps too nitpicky. either way works for me.
