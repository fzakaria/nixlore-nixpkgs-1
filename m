From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] pkgsStatic.haskellPackages: use haskell.packages.ghc94
Date: Sat, 10 Feb 2024 17:14:32 +0000
Message-ID: <287823.patch.dd8abb912117@nixpkgs.nixlore.dev>
In-Reply-To: <287823@nixpkgs.nixlore.dev>
References: <287823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287823/commits/dd8abb912117202ddf9c1e288a421d2f330e6273
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 9.6 doesn't build with static rts etc. with hadrian:
https://github.com/NixOS/nixpkgs/issues/208959

Using GHC 9.4 is a bit safer than 9.8, since packages are generally more
likely to build with the older GHC.
---
 pkgs/top-level/all-packages.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7728a213abea..143066888e28 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16226,9 +16226,11 @@ with pkgs;
 
   haskellPackages = dontRecurseIntoAttrs
     # Prefer native-bignum to avoid linking issues with gmp
+    # GHC 9.6 rts can't be built statically with hadrian, so we need to use 9.4
+    # until 9.8 is ready
+    (if stdenv.hostPlatform.isStatic then haskell.packages.native-bignum.ghc94
     # JS backend can't use gmp
-    (if stdenv.hostPlatform.isStatic || stdenv.hostPlatform.isGhcjs
-    then haskell.packages.native-bignum.ghc96
+    else if stdenv.hostPlatform.isGhcjs then haskell.packages.native-bignum.ghc96
     else haskell.packages.ghc96)
   // { __recurseIntoDerivationForReleaseJobs = true; };
 
@@ -16242,10 +16244,11 @@ with pkgs;
   # plain, cross-compiled compiler (which is only theoretical at the moment).
   ghc = targetPackages.haskellPackages.ghc or
     # Prefer native-bignum to avoid linking issues with gmp
+    # Use 9.4 for static over broken 9.6
+    (if stdenv.targetPlatform.isStatic then haskell.compiler.native-bignum.ghc94
     # JS backend can't use GMP
-    (if stdenv.targetPlatform.isStatic || stdenv.targetPlatform.isGhcjs
-       then haskell.compiler.native-bignum.ghc96
-       else haskell.compiler.ghc96);
+    else if stdenv.targetPlatform.isGhcjs then haskell.compiler.native-bignum.ghc96
+    else haskell.compiler.ghc96);
 
   alex = haskell.lib.compose.justStaticExecutables haskellPackages.alex;
 
