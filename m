From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/67] Avoid top-level `with ...;` in pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
Date: Tue, 19 Mar 2024 23:07:27 +0000
Message-ID: <297289.patch.70fd6b76f211@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/70fd6b76f211aae0f2e97cf64f5a9ac73dc58f65
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hoisted `jailbreakForCurrentVersion` into the outer `let` block since it didn't bind `self` or `super`, and other GHC configuration files had it in that position.
---
 .../configuration-ghc-9.4.x.nix               | 37 ++++++++++++++-----
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 653187007b31..82952f3dea3a 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -1,18 +1,35 @@
 { pkgs, haskellLib }:
 
 let
-  inherit (pkgs) fetchpatch lib;
+  inherit (pkgs) fetchpatch;
+
+  inherit (pkgs.lib) dontRecurseIntoAttrs mapAttrs throw;
+
+  inherit (pkgs.lib.strings) compareVersions;
+
+  inherit (haskellLib)
+    addBuildDepends
+    allowInconsistentDependencies
+    doDistribute
+    doJailbreak
+    dontCheck
+    dontHaddock
+    enableSeparateBinOutput
+    generateOptparseApplicativeCompletions
+    overrideCabal
+    unmarkBroken
+    ;
+
   checkAgainAfter = pkg: ver: msg: act:
-    if builtins.compareVersions pkg.version ver <= 0 then act
+    if compareVersions pkg.version ver <= 0 then act
     else
-      builtins.throw "Check if '${msg}' was resolved in ${pkg.pname} ${pkg.version} and update or remove this";
-in
+      throw "Check if '${msg}' was resolved in ${pkg.pname} ${pkg.version} and update or remove this";
 
-with haskellLib;
-self: super: let
   jailbreakForCurrentVersion = p: v: checkAgainAfter p v "bad bounds" (doJailbreak p);
-in {
-  llvmPackages = lib.dontRecurseIntoAttrs self.ghc.llvmPackages;
+in
+
+self: super: {
+  llvmPackages = dontRecurseIntoAttrs self.ghc.llvmPackages;
 
   # Disable GHC core libraries.
   array = null;
@@ -112,7 +129,7 @@ in {
           Cabal-syntax = lself.Cabal-syntax_3_10_2_0;
         };
       in
-      lib.mapAttrs (_: pkg: doDistribute (pkg.overrideScope hls_overlay)) {
+      mapAttrs (_: pkg: doDistribute (pkg.overrideScope hls_overlay)) {
         haskell-language-server = allowInconsistentDependencies super.haskell-language-server;
         fourmolu = super.fourmolu;
         ormolu = super.ormolu;
@@ -129,7 +146,7 @@ in {
 
   # Packages which need compat library for GHC < 9.6
   inherit
-    (lib.mapAttrs
+    (mapAttrs
       (_: addBuildDepends [ self.foldable1-classes-compat ])
       super)
     indexed-traversable
