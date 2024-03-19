From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/67] Avoid top-level `with ...;` in pkgs/development/haskell-modules/configuration-darwin.nix
Date: Tue, 19 Mar 2024 23:07:22 +0000
Message-ID: <297289.patch.88c23efd9226@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/88c23efd9226909c5d0653b00a6f4b4d04dae0b2
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-darwin.nix  | 26 ++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index e6400e2c46c8..40636ca26a9a 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -3,11 +3,25 @@
 { pkgs, haskellLib }:
 
 let
-  inherit (pkgs) lib darwin;
+  inherit (pkgs) darwin;
+
+  inherit (pkgs.lib) optionalAttrs;
+
+  inherit (haskellLib)
+    addBuildDepend
+    addExtraLibraries
+    addExtraLibrary
+    addPkgconfigDepends
+    addTestToolDepends
+    appendConfigureFlag
+    appendPatch
+    disableCabalFlag
+    doCheck
+    dontCheck
+    overrideCabal
+    ;
 in
 
-with haskellLib;
-
 self: super: ({
 
   # the tests for shell-conduit on Darwin illegitimatey assume non-GNU echo
@@ -94,7 +108,7 @@ self: super: ({
   # I think we can add a propagatedImpureHost dep here, but I’m hoping to
   # get a proper fix available soonish.
   x509-system = overrideCabal (drv:
-    lib.optionalAttrs (!pkgs.stdenv.cc.nativeLibc) {
+    optionalAttrs (!pkgs.stdenv.cc.nativeLibc) {
       postPatch = ''
         substituteInPlace System/X509/MacOS.hs --replace security /usr/bin/security
       '' + (drv.postPatch or "");
@@ -317,7 +331,7 @@ self: super: ({
     stripLen = 1;
   }) super.inline-c-cpp;
 
-} // lib.optionalAttrs pkgs.stdenv.isAarch64 {  # aarch64-darwin
+} // optionalAttrs pkgs.stdenv.isAarch64 {  # aarch64-darwin
 
   # https://github.com/fpco/unliftio/issues/87
   unliftio = dontCheck super.unliftio;
@@ -347,7 +361,7 @@ self: super: ({
   # https://github.com/NixOS/nixpkgs/issues/149692
   Agda = disableCabalFlag "optimise-heavily" super.Agda;
 
-} // lib.optionalAttrs pkgs.stdenv.isx86_64 {  # x86_64-darwin
+} // optionalAttrs pkgs.stdenv.isx86_64 {  # x86_64-darwin
 
   # tests appear to be failing to link or something:
   # https://hydra.nixos.org/build/174540882/nixlog/9
