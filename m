From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libretro: fix build with GCC 14
Date: Sun, 29 Dec 2024 04:01:34 +0000
Message-ID: <368955.rc1899057744@nixpkgs.nixlore.dev>
In-Reply-To: <368955.patch.f65785156a5c@nixpkgs.nixlore.dev>
References: <368955@nixpkgs.nixlore.dev> <368955.patch.f65785156a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368955#discussion_r1899057744
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/fbalpha2012.nix b/pkgs/applications/emulators/libretro/cores/fbalpha2012.nix
> @@ -1,11 +1,14 @@
> [...]
> +  gcc13Stdenv,
>    fetchFromGitHub,
>    mkLibretroCore,
>  }:
>  mkLibretroCore {
>    core = "fbalpha2012";
>    version = "0-unstable-2024-10-21";
> +  # https://github.com/libretro/fbalpha2012/issues/116

this failure is a real bug. it assigns an `int*` to a `long*` (which is a crc32 table) then does uses the table to do encrypt / decryption using the wrong crc32 values.  the code vendored from zlib so it is easy enough to replace.

unvendor zlib and minizip
```diff
diff --git a/pkgs/applications/emulators/libretro/cores/fbalpha2012.nix b/pkgs/applications/emulators/libretro/cores/fbalpha2012.nix
index febf6f7935a8..aadf09cb7822 100644
--- a/pkgs/applications/emulators/libretro/cores/fbalpha2012.nix
+++ b/pkgs/applications/emulators/libretro/cores/fbalpha2012.nix
@@ -2,8 +2,10 @@
   lib,
   fetchFromGitHub,
   mkLibretroCore,
+  zlib,
+  runCommand
 }:
-mkLibretroCore {
+mkLibretroCore rec {
   core = "fbalpha2012";
   version = "0-unstable-2024-10-21";
 
@@ -14,8 +16,27 @@ mkLibretroCore {
     hash = "sha256-giEV09dT/e82bmDlRkxpkW04JcsEZc/enIPecqYtg3c=";
   };
 
+  sourceRoot = "${src.name}/svn-current/trunk";
+
+  # unvendor zlib and broken minizip code
+  postPatch = let
+    minizip-src = runCommand "minizip-src" {} ''
+      mkdir $out
+      unpackFile ${zlib.src}
+      cp */contrib/minizip/{unzip.*,ioapi.*,crypt.h} $out/
+    '';
+  in ''
+    substituteInPlace ${makefile} \
+      --replace-fail '-I$(FBA_LIB_DIR)/zlib' ""
+
+    cp ${minizip-src}/* src/burner
+  '';
+
+  buildInputs = [ zlib ];
+
+  makeFlags = [ "EXTERNAL_ZLIB=1" ];
+
   makefile = "makefile.libretro";
-  preBuild = "cd svn-current/trunk";
 
   meta = {
     description = "Port of Final Burn Alpha ~2012 to libretro";

```
