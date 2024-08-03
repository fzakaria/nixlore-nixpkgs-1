From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] freshBootstrapTools: run nixfmt
Date: Sat, 03 Aug 2024 00:43:03 +0000
Message-ID: <331878.patch.e915f6b32ee2@nixpkgs.nixlore.dev>
In-Reply-To: <331878@nixpkgs.nixlore.dev>
References: <331878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331878/commits/e915f6b32ee29405e803cd67e0c80cbfafd61319
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 29 ++++++++++++++++++----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 31e16ab6ad7e..77834e55f66a 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -1,11 +1,21 @@
-{ pkgs ? import ../../.. {} }:
+{
+  pkgs ? import ../../.. { },
+}:
 
 let
   inherit (pkgs) lib stdenv config;
+
   libc = pkgs.stdenv.cc.libc;
-  patchelf = pkgs.patchelf.overrideAttrs(previousAttrs: {
-    NIX_CFLAGS_COMPILE = (previousAttrs.NIX_CFLAGS_COMPILE or []) ++ [ "-static-libgcc" "-static-libstdc++" ];
-    NIX_CFLAGS_LINK = (previousAttrs.NIX_CFLAGS_LINK or []) ++ [ "-static-libgcc" "-static-libstdc++" ];
+
+  patchelf = pkgs.patchelf.overrideAttrs (previousAttrs: {
+    NIX_CFLAGS_COMPILE = (previousAttrs.NIX_CFLAGS_COMPILE or [ ]) ++ [
+      "-static-libgcc"
+      "-static-libstdc++"
+    ];
+    NIX_CFLAGS_LINK = (previousAttrs.NIX_CFLAGS_LINK or [ ]) ++ [
+      "-static-libgcc"
+      "-static-libstdc++"
+    ];
   });
 in
 rec {
@@ -35,6 +45,7 @@ rec {
   };
 
   bootGCC = pkgs.gcc.cc.override { enableLTO = false; };
+
   bootBinutils = pkgs.binutils.bintools.override {
     withAllTargets = false;
     # Don't need two linkers, disable whatever's not primary/default.
@@ -44,7 +55,15 @@ rec {
   };
 
   build = pkgs.callPackage ./stdenv-bootstrap-tools.nix {
-    inherit bootBinutils coreutilsMinimal tarMinimal busyboxMinimal bootGCC libc patchelf;
+    inherit
+      bootBinutils
+      coreutilsMinimal
+      tarMinimal
+      busyboxMinimal
+      bootGCC
+      libc
+      patchelf
+      ;
   };
 
   inherit (build) bootstrapFiles;
