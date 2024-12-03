From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.compiler.ghc984: init at 9.8.4
Date: Tue, 03 Dec 2024 23:07:20 +0000
Message-ID: <361586.patch.aa4b4ab2277f@nixpkgs.nixlore.dev>
In-Reply-To: <361586@nixpkgs.nixlore.dev>
References: <361586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361586/commits/aa4b4ab2277fb343f66c1e3418f45075f7927083
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.haskell.org/ghc/blog/20241202-ghc-9.8.4-released.html
---
 pkgs/development/compilers/ghc/9.8.4.nix |  4 ++++
 pkgs/top-level/haskell-packages.nix      | 23 +++++++++++++++++++++++
 pkgs/top-level/release-haskell.nix       |  7 ++++---
 3 files changed, 31 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/compilers/ghc/9.8.4.nix

diff --git a/pkgs/development/compilers/ghc/9.8.4.nix b/pkgs/development/compilers/ghc/9.8.4.nix
new file mode 100644
index 000000000000..2596249a70b4
--- /dev/null
+++ b/pkgs/development/compilers/ghc/9.8.4.nix
@@ -0,0 +1,4 @@
+import ./common-hadrian.nix rec {
+  version = "9.8.4";
+  sha256 = "17e8188f3c8a5c2f73fb4e35d01032e8dc258835ec876d52c8ad8ee3d24b2fc5";
+}
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index ececbd86ee3e..c0ce67d2df9b 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -400,6 +400,24 @@ in {
       buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_15;
       llvmPackages = pkgs.llvmPackages_15;
     };
+    ghc984 = callPackage ../development/compilers/ghc/9.8.4.nix {
+      bootPkgs =
+        # For GHC 9.6 no armv7l bindists are available.
+        if stdenv.buildPlatform.isAarch32 then
+          bb.packages.ghc963
+        else if stdenv.buildPlatform.isPower64 && stdenv.buildPlatform.isLittleEndian then
+          bb.packages.ghc963
+        else
+          bb.packages.ghc963Binary;
+      inherit (buildPackages.python3Packages) sphinx;
+      # Need to use apple's patched xattr until
+      # https://github.com/xattr/xattr/issues/44 and
+      # https://github.com/xattr/xattr/issues/55 are solved.
+      inherit (buildPackages.darwin) xattr autoSignDarwinBinariesHook;
+      # Support range >= 11 && < 16
+      buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_15;
+      llvmPackages = pkgs.llvmPackages_15;
+    };
     ghc98 = compiler.ghc982; # HLS doesn't work yet with 9.8.3
     ghc9101 = callPackage ../development/compilers/ghc/9.10.1.nix {
       bootPkgs =
@@ -589,6 +607,11 @@ in {
       ghc = bh.compiler.ghc983;
       compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.8.x.nix { };
     };
+    ghc984 = callPackage ../development/haskell-modules {
+      buildHaskellPackages = bh.packages.ghc984;
+      ghc = bh.compiler.ghc984;
+      compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.8.x.nix { };
+    };
     ghc98 = packages.ghc982; # HLS doesn't work yet with 9.8.3
     ghc9101 = callPackage ../development/haskell-modules {
       buildHaskellPackages = bh.packages.ghc9101;
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 7df396f4327f..4ba7c60ad29a 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -76,6 +76,7 @@ let
     ghc981
     ghc982
     ghc983
+    ghc984
     ghc9101
   ];
 
@@ -466,8 +467,8 @@ let
               ;
             };
 
-            haskell.packages.native-bignum.ghc983 = {
-              inherit (packagePlatforms pkgs.pkgsStatic.haskell.packages.native-bignum.ghc983)
+            haskell.packages.native-bignum.ghc984 = {
+              inherit (packagePlatforms pkgs.pkgsStatic.haskell.packages.native-bignum.ghc984)
                 hello
                 random
                 QuickCheck
@@ -721,7 +722,7 @@ let
         constituents = accumulateDerivations [
           jobs.pkgsStatic.haskell.packages.native-bignum.ghc948 # non-hadrian
           jobs.pkgsStatic.haskellPackages
-          jobs.pkgsStatic.haskell.packages.native-bignum.ghc983
+          jobs.pkgsStatic.haskell.packages.native-bignum.ghc984
         ];
       };
     }
