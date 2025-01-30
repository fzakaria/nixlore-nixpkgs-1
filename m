From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] haskell: pkgs.lib -> lib
Date: Thu, 30 Jan 2025 17:06:13 +0000
Message-ID: <378063.patch.d370c672e10d@nixpkgs.nixlore.dev>
In-Reply-To: <378063@nixpkgs.nixlore.dev>
References: <378063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378063/commits/d370c672e10dfbf188502699f2e48deccd337511
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haskell-packages.nix | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 1f1f059a7b58..32506054c5e4 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -336,26 +336,22 @@ in
       # build with integer-simple instead of integer-gmp.
       integer-simple =
         let
-          integerSimpleGhcNames = pkgs.lib.filter (name: builtins.elem name integerSimpleIncludes) (
-            pkgs.lib.attrNames compiler
+          integerSimpleGhcNames = lib.filter (name: builtins.elem name integerSimpleIncludes) (
+            lib.attrNames compiler
           );
         in
         pkgs.recurseIntoAttrs (
-          pkgs.lib.genAttrs integerSimpleGhcNames (
-            name: compiler.${name}.override { enableIntegerSimple = true; }
-          )
+          lib.genAttrs integerSimpleGhcNames (name: compiler.${name}.override { enableIntegerSimple = true; })
         );
 
       # Starting from GHC 9, integer-{simple,gmp} is replaced by ghc-bignum
       # with "native" and "gmp" backends.
       native-bignum =
         let
-          nativeBignumGhcNames = pkgs.lib.filter nativeBignumIncludePred (pkgs.lib.attrNames compiler);
+          nativeBignumGhcNames = lib.filter nativeBignumIncludePred (lib.attrNames compiler);
         in
         pkgs.recurseIntoAttrs (
-          pkgs.lib.genAttrs nativeBignumGhcNames (
-            name: compiler.${name}.override { enableNativeBignum = true; }
-          )
+          lib.genAttrs nativeBignumGhcNames (name: compiler.${name}.override { enableNativeBignum = true; })
         );
 
       ghc865Binary = callPackage ../development/compilers/ghc/8.6.5-binary.nix {
@@ -411,16 +407,16 @@ in
       # using integer-simple instead of integer-gmp.
       integer-simple =
         let
-          integerSimpleGhcNames = pkgs.lib.filter (name: builtins.elem name integerSimpleIncludes) (
-            pkgs.lib.attrNames packages
+          integerSimpleGhcNames = lib.filter (name: builtins.elem name integerSimpleIncludes) (
+            lib.attrNames packages
           );
         in
-        pkgs.lib.genAttrs integerSimpleGhcNames (
+        lib.genAttrs integerSimpleGhcNames (
           name:
           packages.${name}.override (oldAttrs: {
             ghc = bh.compiler.integer-simple.${name};
             buildHaskellPackages = bh.packages.integer-simple.${name};
-            overrides = pkgs.lib.composeExtensions (oldAttrs.overrides or (_: _: { })) (
+            overrides = lib.composeExtensions (oldAttrs.overrides or (_: _: { })) (
               _: _: { integer-simple = null; }
             );
           })
@@ -428,9 +424,9 @@ in
 
       native-bignum =
         let
-          nativeBignumGhcNames = pkgs.lib.filter nativeBignumIncludePred (pkgs.lib.attrNames compiler);
+          nativeBignumGhcNames = lib.filter nativeBignumIncludePred (lib.attrNames compiler);
         in
-        pkgs.lib.genAttrs nativeBignumGhcNames (
+        lib.genAttrs nativeBignumGhcNames (
           name:
           packages.${name}.override {
             ghc = bh.compiler.native-bignum.${name};
