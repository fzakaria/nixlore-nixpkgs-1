From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] haskell.compiler.ghc912: 9.12.1 -> 9.12.2
Date: Sun, 05 Jan 2025 01:31:33 +0000
Message-ID: <371032.patch.568da741eef2@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/568da741eef229d8129e92075ab5bf480777f2d8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keeping ghc9121 in release-haskell.nix is pointless since it has a
miscompilation bug that affects central packages.

Co-authored-by: sternenseemann <sternenseemann@systemli.org>
---
 pkgs/top-level/haskell-packages.nix |  4 ++--
 pkgs/top-level/release-haskell.nix  | 11 ++++++-----
 2 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index c31f0150e4ef..3e5459fd00f4 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -393,7 +393,7 @@ in
         buildTargetLlvmPackages = pkgsBuildTarget.llvmPackages_19;
         llvmPackages = pkgs.llvmPackages_19;
       };
-      ghc912 = compiler.ghc9121;
+      ghc912 = compiler.ghc9122;
       ghcHEAD = callPackage ../development/compilers/ghc/head.nix {
         bootPkgs =
           # No suitable bindist packaged yet
@@ -565,7 +565,7 @@ in
         ghc = bh.compiler.ghc9122;
         compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-9.12.x.nix { };
       };
-      ghc912 = packages.ghc9121;
+      ghc912 = packages.ghc9122;
       ghcHEAD = callPackage ../development/haskell-modules {
         buildHaskellPackages = bh.packages.ghcHEAD;
         ghc = bh.compiler.ghcHEAD;
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 4ab6828c7abb..7341ab72c9b5 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -77,7 +77,8 @@ let
     ghc983
     ghc984
     ghc9101
-    ghc9121
+    # exclude ghc9121 due to severe miscompilation bug
+    ghc9122
   ];
 
   # packagePlatforms applied to `haskell.packages.*`
@@ -582,7 +583,7 @@ let
       hlint = lib.subtractLists [
         compilerNames.ghc902
         compilerNames.ghc9101
-        compilerNames.ghc9121
+        compilerNames.ghc9122
       ] released;
       hpack = released;
       hsdns = released;
@@ -601,10 +602,10 @@ let
       ghc-lib-parser = released;
       ghc-lib-parser-ex = released;
       ghc-source-gen = lib.subtractLists [
-        compilerNames.ghc9121
+        compilerNames.ghc9122
       ] released;
       ghc-tags = lib.subtractLists [
-        compilerNames.ghc9121
+        compilerNames.ghc9122
       ] released;
       hashable = released;
       primitive = released;
@@ -615,7 +616,7 @@ let
       ];
       weeder = lib.subtractLists [
         compilerNames.ghc9101
-        compilerNames.ghc9121
+        compilerNames.ghc9122
       ] released;
     })
     {
