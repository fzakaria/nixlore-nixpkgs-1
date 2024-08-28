From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pkgs/stdenv/linux: bootstrap fetchurl earlier
Date: Wed, 28 Aug 2024 15:44:43 +0000
Message-ID: <337961.patch.f9ec0cf7aa26@nixpkgs.nixlore.dev>
In-Reply-To: <337961@nixpkgs.nixlore.dev>
References: <337961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337961/commits/f9ec0cf7aa264b8626c53afb57fbfc99b71e1c5c
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change bootstraps fetchurl earlier in the pkgs/stdenv/linux stages
for use with other fetchers like fetchzip.
---
 pkgs/stdenv/linux/default.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index c5e0498de66a..a6128f248581 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -146,8 +146,11 @@ let
     isFromBootstrapFiles = true;
   };
 
-  getLibc = stage: stage.${localSystem.libc};
+  fetchurlBoot = import ../../build-support/fetchurl/boot.nix {
+    inherit system;
+  };
 
+  getLibc = stage: stage.${localSystem.libc};
 
   # This function builds the various standard environments used during
   # the bootstrap.  In all stages, we build an stdenv and the package
@@ -173,9 +176,7 @@ let
         shell = "${bootstrapTools}/bin/bash";
         initialPath = [bootstrapTools];
 
-        fetchurlBoot = import ../../build-support/fetchurl/boot.nix {
-          inherit system;
-        };
+        inherit fetchurlBoot;
 
         cc = if prevStage.gcc-unwrapped == null
              then null
@@ -202,7 +203,7 @@ let
           '';
         });
 
-        overrides = self: super: (overrides self super) // { fetchurl = thisStdenv.fetchurlBoot; };
+        inherit overrides;
       };
 
     in {
@@ -268,6 +269,7 @@ in
       };
       coreutils = bootstrapTools;
       gnugrep = bootstrapTools;
+      fetchurl = fetchurlBoot;
     };
   })
 
@@ -309,6 +311,8 @@ in
       # won't be included in the final stdenv and won't be exported to
       # top-level pkgs as an override either.
       perl = super.perl.override { enableThreading = false; enableCrypt = false; };
+
+      fetchurl = fetchurlBoot;
     };
 
     # `gettext` comes with obsolete config.sub/config.guess that don't recognize LoongArch64.
@@ -397,6 +401,8 @@ in
               find $lib/lib/ -name \*.so\* -exec patchelf --shrink-rpath {} \; || true
             '';
           });
+
+        fetchurl = fetchurlBoot;
       };
 
       # `gettext` comes with obsolete config.sub/config.guess that don't recognize LoongArch64.
@@ -481,6 +487,7 @@ in
           NIX_CFLAGS_COMPILE = (previousAttrs.NIX_CFLAGS_COMPILE or "") + " -static-libstdc++";
         });
 
+      fetchurl = fetchurlBoot;
     };
 
     # `gettext` comes with obsolete config.sub/config.guess that don't recognize LoongArch64.
@@ -522,6 +529,7 @@ in
         # so we can add them to allowedRequisites below
         passthru = a.passthru // { inherit (self) gmp mpfr libmpc isl; };
       });
+      fetchurl = fetchurlBoot;
     };
     extraNativeBuildInputs = [
       prevStage.patchelf
@@ -601,6 +609,7 @@ in
     assert isBuiltByNixpkgsCompiler prevStage.patchelf;
     {
     inherit config overlays;
+
     stdenv = import ../generic rec {
       name = "stdenv-linux";
 
@@ -624,7 +633,7 @@ in
 
       shell = cc.shell;
 
-      inherit (prevStage.stdenv) fetchurlBoot;
+      inherit fetchurlBoot;
 
       extraAttrs = {
         inherit bootstrapTools;
