From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] freshBootstrapTools: avoid top-level with
Date: Sat, 03 Aug 2024 00:43:00 +0000
Message-ID: <331878.patch.0a8120ff7d86@nixpkgs.nixlore.dev>
In-Reply-To: <331878@nixpkgs.nixlore.dev>
References: <331878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331878/commits/0a8120ff7d864a6575425ae8655b9d21f88aa8fc
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 1dafc924454b..192496e549d2 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -1,15 +1,15 @@
 { pkgs ? import ../../.. {} }:
 
 let
+  inherit (pkgs) lib stdenv config;
   libc = pkgs.stdenv.cc.libc;
   patchelf = pkgs.patchelf.overrideAttrs(previousAttrs: {
     NIX_CFLAGS_COMPILE = (previousAttrs.NIX_CFLAGS_COMPILE or []) ++ [ "-static-libgcc" "-static-libstdc++" ];
     NIX_CFLAGS_LINK = (previousAttrs.NIX_CFLAGS_LINK or []) ++ [ "-static-libgcc" "-static-libstdc++" ];
   });
-in with pkgs; rec {
-
-
-  coreutilsMinimal = coreutils.override (args: {
+in
+rec {
+  coreutilsMinimal = pkgs.coreutils.override (args: {
     # We want coreutils without ACL/attr support.
     aclSupport = false;
     attrSupport = false;
@@ -17,10 +17,10 @@ in with pkgs; rec {
     singleBinary = "symlinks";
   });
 
-  tarMinimal = gnutar.override { acl = null; };
+  tarMinimal = pkgs.gnutar.override { acl = null; };
 
-  busyboxMinimal = busybox.override {
-    useMusl = lib.meta.availableOn stdenv.hostPlatform musl;
+  busyboxMinimal = pkgs.busybox.override {
+    useMusl = lib.meta.availableOn stdenv.hostPlatform pkgs.musl;
     enableStatic = true;
     enableMinimal = true;
     extraConfig = ''
@@ -34,8 +34,8 @@ in with pkgs; rec {
     '';
   };
 
-  bootGCC = gcc.cc.override { enableLTO = false; };
-  bootBinutils = binutils.bintools.override {
+  bootGCC = pkgs.gcc.cc.override { enableLTO = false; };
+  bootBinutils = pkgs.binutils.bintools.override {
     withAllTargets = false;
     # Don't need two linkers, disable whatever's not primary/default.
     enableGold = false;
@@ -43,7 +43,7 @@ in with pkgs; rec {
     enableShared = false;
   };
 
-  build = callPackage ./stdenv-bootstrap-tools.nix {
+  build = pkgs.callPackage ./stdenv-bootstrap-tools.nix {
     inherit bootBinutils coreutilsMinimal tarMinimal busyboxMinimal bootGCC libc patchelf;
   };
 
@@ -70,7 +70,7 @@ in with pkgs; rec {
     }
     else throw "unsupported libc";
 
-  test = callPackage ./test-bootstrap-tools.nix {
+  test = pkgs.callPackage ./test-bootstrap-tools.nix {
     inherit bootstrapTools;
     inherit (bootstrapFiles) busybox;
   };
