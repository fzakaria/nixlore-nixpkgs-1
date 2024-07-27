From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] freshBootstrapTools: extract bootstrapFiles as a passthru on its core derivation
Date: Sat, 27 Jul 2024 18:40:21 +0000
Message-ID: <330481.patch.d0d5a7a112ac@nixpkgs.nixlore.dev>
In-Reply-To: <330481@nixpkgs.nixlore.dev>
References: <330481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330481/commits/d0d5a7a112ac7c836dc8c6811107e047b162d0b9
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/make-bootstrap-tools.nix   |  7 +------
 pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix | 14 ++++++++++++--
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
index 075e3aeec1d1..0a81b86be5ea 100644
--- a/pkgs/stdenv/darwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
@@ -25,12 +25,7 @@ in
 
 rec {
   build = pkgs.callPackage ./stdenv-bootstrap-tools.nix { };
-  bootstrapFiles = {
-    bootstrapTools = "${build}/on-server/bootstrap-tools.tar.xz";
-    unpack = pkgs.runCommand "unpack" { allowedReferences = []; } ''
-      cp -r ${build}/unpack $out
-    '';
-  };
+  inherit (build) bootstrapFiles;
 
   bootstrapTools = pkgs.callPackage ./bootstrap-tools.nix {
     inherit (bootstrapFiles) bootstrapTools unpack;
diff --git a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
index 0aa15d526f9f..0ad585ebd354 100644
--- a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
@@ -29,12 +29,13 @@
   openssl,
   patch,
   pbzx,
+  runCommand,
   writeText,
   xar,
   xz,
   zlib,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   name = "stdenv-bootstrap-tools";
 
   nativeBuildInputs = [
@@ -290,7 +291,16 @@ stdenv.mkDerivation {
 
   allowedReferences = [ ];
 
+  passthru = {
+    bootstrapFiles = {
+      bootstrapTools = "${finalAttrs.finalPackage}/on-server/bootstrap-tools.tar.xz";
+      unpack = runCommand "unpack" { allowedReferences = [ ]; } ''
+        cp -r ${finalAttrs.finalPackage}/unpack $out
+      '';
+    };
+  };
+
   meta = {
     maintainers = [ lib.maintainers.copumpkin ];
   };
-}
+})
