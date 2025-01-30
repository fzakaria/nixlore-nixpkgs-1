From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] haskell: convert nativeBignumExcludes into predicate
Date: Thu, 30 Jan 2025 17:06:09 +0000
Message-ID: <378063.patch.bc14293b335a@nixpkgs.nixlore.dev>
In-Reply-To: <378063@nixpkgs.nixlore.dev>
References: <378063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378063/commits/bc14293b335ae922adab8371021ff144eb11e68d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means that we no longer need to expand this list whenever we add a
new GHC bindist.
---
 pkgs/top-level/haskell-packages.nix | 33 +++++++++++++----------------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index a3f00c95b763..5a6caf30543d 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -17,20 +17,19 @@ let
     "ghc8107"
   ];
 
-  # TODO(sterni): automagic
-  nativeBignumExcludes = integerSimpleIncludes ++ [
-    # haskell.compiler sub groups
-    "integer-simple"
-    "native-bignum"
-    # Binary GHCs
-    "ghc865Binary"
-    "ghc8107Binary"
-    "ghc924Binary"
-    "ghc963Binary"
-    # ghcjs
-    "ghcjs"
-    "ghcjs810"
-  ];
+  # Matches all attributes in compiler that support native-bignum only builds
+  nativeBignumIncludePred =
+    name:
+    !(
+      lib.hasSuffix "Binary" name
+      || lib.hasPrefix "ghcjs" name
+      || lib.elem name integerSimpleIncludes
+      || lib.elem name [
+        # haskell.compiler sub groups
+        "integer-simple"
+        "native-bignum"
+      ]
+    );
 
   callPackage = newScope {
     haskellLib = pkgs.haskell.lib.compose;
@@ -288,9 +287,7 @@ in
       # with "native" and "gmp" backends.
       native-bignum =
         let
-          nativeBignumGhcNames = pkgs.lib.filter (name: !(builtins.elem name nativeBignumExcludes)) (
-            pkgs.lib.attrNames compiler
-          );
+          nativeBignumGhcNames = pkgs.lib.filter nativeBignumIncludePred (pkgs.lib.attrNames compiler);
         in
         pkgs.recurseIntoAttrs (
           pkgs.lib.genAttrs nativeBignumGhcNames (
@@ -512,7 +509,7 @@ in
 
       native-bignum =
         let
-          nativeBignumGhcNames = pkgs.lib.filter (name: !(builtins.elem name nativeBignumExcludes)) (
+          nativeBignumGhcNames = pkgs.lib.filter nativeBignumIncludePred (
             pkgs.lib.attrNames compiler
           );
         in
