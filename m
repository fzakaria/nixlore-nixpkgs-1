From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgsStatic.haskell.packages.native-bignum.ghc96+: fix TemplateHaskell
Date: Tue, 18 Feb 2025 18:50:06 +0000
Message-ID: <383165.patch.abd801591520@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165/commits/abd8015915201ea44889ee0f1286b47fb900577a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hadrian needs to know whether the Stage1 compiler will be able to run on
the build machine to determine which libs and tools to build. However,
the naive approach of comparing host vs target triple is insufficient
for nixpkgs. The most prominent case is pkgsStatic on Linux, where the
triple differs because of a different libc (glibc -> musl). But of
course, we can still run the Stage1 compiler very well.

Thus, we just tell Hadrian that this case is *not* cross, by fixing up
configure to always return "no" when asked about cross compilation.

Resolves #275304
---
 .../compilers/ghc/common-hadrian.nix          | 21 +++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 70fa72557d8d..ff2afa389ad0 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -56,7 +56,7 @@
   gmp,
 
   # If enabled, use -fPIC when compiling static libs.
-  enableRelocatedStaticLibs ? stdenv.targetPlatform != stdenv.hostPlatform,
+  enableRelocatedStaticLibs ? !stdenv.targetPlatform.canExecute stdenv.hostPlatform,
 
   # Exceeds Hydra output limit (at the time of writing ~3GB) when cross compiled to riscv64.
   # A riscv64 cross-compiler fits into the limit comfortably.
@@ -75,8 +75,8 @@
       stdenv.targetPlatform.isWindows
       || stdenv.targetPlatform.isGhcjs
       # terminfo can't be built for cross
-      || (stdenv.buildPlatform != stdenv.hostPlatform)
-      || (stdenv.hostPlatform != stdenv.targetPlatform)
+      || (!stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+      || (!stdenv.hostPlatform.canExecute stdenv.targetPlatform)
     ),
 
   # Libdw.c only supports x86_64, i686 and s390x as of 2022-08-04
@@ -336,7 +336,7 @@ let
 
   # TODO(@Ericson2314) Make unconditional
   targetPrefix = lib.optionalString (
-    targetPlatform.config != hostPlatform.config
+    !hostPlatform.canExecute targetPlatform
   ) "${targetPlatform.config}-";
 
   hadrianSettings =
@@ -476,7 +476,7 @@ in
 
 stdenv.mkDerivation (
   {
-    pname = "${targetPrefix}ghc${variantSuffix}";
+    pname = "${targetPlatform.config}-ghc${variantSuffix}";
     inherit version;
 
     src = ghcSrc;
@@ -598,6 +598,15 @@ stdenv.mkDerivation (
           "-j$NIX_BUILD_CORES"
           ${lib.escapeShellArgs hadrianSettings}
         )
+      ''
+      # "native cross", e.g. pkgsStatic & co, should not be treated as "cross" by hadrian / GHC, otherwise
+      # the internal interpreter and iserve are not built, and Template Haskell will not be supported.
+      + lib.optionalString (hostPlatform.canExecute targetPlatform) ''
+        substituteInPlace configure \
+          --replace-fail 'CrossCompiling=YES' \
+                         'CrossCompiling=NO' \
+          --replace-fail 'cross_compiling=yes' \
+                         'cross_compiling=no'
       '';
 
     ${if targetPlatform.isGhcjs then "configureScript" else null} = "emconfigure ./configure";
@@ -843,7 +852,7 @@ stdenv.mkDerivation (
 
       # TODO(@sternenseemann): there's no stage0:exe:haddock target by default,
       # so haddock isn't available for GHC cross-compilers. Can we fix that?
-      hasHaddock = stdenv.hostPlatform == stdenv.targetPlatform;
+      hasHaddock = stdenv.hostPlatform.canExecute stdenv.targetPlatform;
 
       bootstrapAvailable = lib.meta.availableOn stdenv.buildPlatform bootPkgs.ghc;
     };
