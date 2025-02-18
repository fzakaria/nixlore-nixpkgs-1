From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pkgsMusl.pkgsStatic.haskell.packages.native-bignum.ghc96+.hello: fix build
Date: Tue, 18 Feb 2025 18:50:05 +0000
Message-ID: <383165.patch.c85e1af63107@nixpkgs.nixlore.dev>
In-Reply-To: <383165@nixpkgs.nixlore.dev>
References: <383165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383165/commits/c85e1af631078241941b0731820ee7420f62ba13
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nesting pkgsStatic inside pkgsMusl results in:
- build platform: musl, shared libs
- host/target platform: musl, static libs

We consider this cross, because of the difference in shared vs static
libs. However, GHC does not - it only looks at the system triple, which
is identical. Thus GHC will not prefix its binaries and folders. We need
to compensate for that by applying the targetPrefix only when *GHC
thinks we are cross**, and not when we do.

This then leads to the next problem: Since we're adding both "ghc" and
"systemGhc" to PATH and they are both without prefix... naturally either
the build of Setup.hs or the main build will fail, because it uses the
wrong compiler for the package-db. This leads to either trying to
statically link Setup.hs, when only shared libs are available - or to
trying to dynamically link the main package, when only static libs are
available.

The simplest solution for this is, to just use the host compiler for
Setup.hs, as long as we can run the code it produces. With the
canExecute check we only provide a single GHC whenever we're compiling
"native cross".
---
 pkgs/development/compilers/ghc/common-hadrian.nix    |  4 +++-
 pkgs/development/haskell-modules/generic-builder.nix | 12 +++++++-----
 2 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index f4f40bec3f22..70fa72557d8d 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -335,7 +335,9 @@ let
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
 
   # TODO(@Ericson2314) Make unconditional
-  targetPrefix = lib.optionalString (targetPlatform != hostPlatform) "${targetPlatform.config}-";
+  targetPrefix = lib.optionalString (
+    targetPlatform.config != hostPlatform.config
+  ) "${targetPlatform.config}-";
 
   hadrianSettings =
     # -fexternal-dynamic-refs apparently (because it's not clear from the
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 0ca8d05a2dc7..36aaa477edea 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -14,8 +14,6 @@
 }:
 
 let
-  isCross = stdenv.buildPlatform != stdenv.hostPlatform;
-
   # Note that ghc.isGhcjs != stdenv.hostPlatform.isGhcjs.
   # ghc.isGhcjs implies that we are using ghcjs, a project separate from GHC.
   # (mere) stdenv.hostPlatform.isGhcjs means that we are using GHC's JavaScript
@@ -71,7 +69,7 @@ in
   buildFlags ? [ ],
   haddockFlags ? [ ],
   description ? null,
-  doCheck ? !isCross,
+  doCheck ? stdenv.buildPlatform == stdenv.hostPlatform, # TODO: Turn this into canExecute
   doBenchmark ? false,
   doHoogle ? true,
   doHaddockQuickjump ? doHoogle,
@@ -232,7 +230,8 @@ let
   #
   # Same as our GHC, unless we're cross, in which case it is native GHC with the
   # same version, or ghcjs, in which case its the ghc used to build ghcjs.
-  setupGhc = buildHaskellPackages.ghc;
+  setupGhc =
+    if stdenv.buildPlatform.canExecute stdenv.hostPlatform then ghc else buildHaskellPackages.ghc;
 
   # the target dir for haddock documentation
   docdir = docoutput: docoutput + "/share/doc/" + pname + "-" + version;
@@ -360,7 +359,7 @@ let
     ++ optionals isGhcjs [
       "--ghcjs"
     ]
-    ++ optionals isCross (
+    ++ optionals (stdenv.buildPlatform != stdenv.hostPlatform) (
       [
         "--configure-option=--host=${stdenv.hostPlatform.config}"
       ]
@@ -969,6 +968,9 @@ lib.fix (
             withHoogle ? false,
           }:
           let
+            # Needs to match the condition for setupGhc.
+            isCross = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
             name = "ghc-shell-for-${drv.name}";
 
             withPackages = if withHoogle then ghcWithHoogle else ghcWithPackages;
