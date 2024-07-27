From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] freshBootstrapTools: remove rec in favor of explicit attrset building
Date: Sat, 27 Jul 2024 18:40:23 +0000
Message-ID: <330481.patch.1441f48d9952@nixpkgs.nixlore.dev>
In-Reply-To: <330481@nixpkgs.nixlore.dev>
References: <330481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330481/commits/1441f48d9952de0dcff900bfb943b87a9d0120a7
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/make-bootstrap-tools.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
index b8189ccf2456..49ea90cda7bd 100644
--- a/pkgs/stdenv/darwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
@@ -27,14 +27,11 @@ let
       { };
 
   pkgs = import pkgspath ({ inherit localSystem; } // cross // custom-bootstrap);
-in
 
-rec {
   build = pkgs.callPackage ./stdenv-bootstrap-tools.nix { };
-  inherit (build) bootstrapFiles;
 
   bootstrapTools = pkgs.callPackage ./bootstrap-tools.nix {
-    inherit (bootstrapFiles) bootstrapTools unpack;
+    inherit (build.bootstrapFiles) bootstrapTools unpack;
   };
 
   test = pkgs.callPackage ./test-bootstrap-tools.nix { inherit bootstrapTools; };
@@ -50,9 +47,19 @@ rec {
       args:
       let
         args' = args // {
-          inherit bootstrapFiles;
+          inherit (build) bootstrapFiles;
         };
       in
       (import (test-pkgspath + "/pkgs/stdenv/darwin") args');
   };
+in
+{
+  inherit
+    build
+    bootstrapTools
+    test
+    test-pkgs
+    ;
+
+  inherit (build) bootstrapFiles;
 }
