From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] freshBootstrapTools.build: put bootstrapFiles into stdenv-bootstrap-tools.nix
Date: Sat, 03 Aug 2024 00:42:59 +0000
Message-ID: <331878.patch.fd5887f5d07b@nixpkgs.nixlore.dev>
In-Reply-To: <331878@nixpkgs.nixlore.dev>
References: <331878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331878/commits/fd5887f5d07b63e3913ec4e5659e8885249c1030
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix   |  6 +-----
 pkgs/stdenv/linux/stdenv-bootstrap-tools.nix | 15 +++++++++++++--
 2 files changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 6bf42fe0f9ca..1dafc924454b 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -47,11 +47,7 @@ in with pkgs; rec {
     inherit bootBinutils coreutilsMinimal tarMinimal busyboxMinimal bootGCC libc patchelf;
   };
 
-  bootstrapFiles = {
-    # Make them their own store paths to test that busybox still works when the binary is named /nix/store/HASH-busybox
-    busybox = runCommand "busybox" {} "cp ${build}/on-server/busybox $out";
-    bootstrapTools = runCommand "bootstrap-tools.tar.xz" {} "cp ${build}/on-server/bootstrap-tools.tar.xz $out";
-  };
+  inherit (build) bootstrapFiles;
 
   bootstrapTools =
     let extraAttrs = lib.optionalAttrs
diff --git a/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix b/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
index a1bad3ee31d3..894c70389267 100644
--- a/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/stdenv-bootstrap-tools.nix
@@ -23,6 +23,7 @@
   mpfr,
   patch,
   patchelf,
+  runCommand,
   tarMinimal,
   zlib,
 }:
@@ -30,7 +31,7 @@ let
   # ${libc.src}/sysdeps/unix/sysv/linux/loongarch/lp64/libnsl.abilist does not exist!
   withLibnsl = !stdenv.hostPlatform.isLoongArch64;
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   name = "stdenv-bootstrap-tools";
 
   meta = {
@@ -208,4 +209,14 @@ stdenv.mkDerivation {
   # that we can safely copy them out of the store and to other
   # locations in the store.
   allowedReferences = [ ];
-}
+
+  passthru = {
+    bootstrapFiles = {
+      # Make them their own store paths to test that busybox still works when the binary is named /nix/store/HASH-busybox
+      busybox = runCommand "busybox" { } "cp ${finalAttrs.finalPackage}/on-server/busybox $out";
+      bootstrapTools =
+        runCommand "bootstrap-tools.tar.xz" { }
+          "cp ${finalAttrs.finalPackage}/on-server/bootstrap-tools.tar.xz $out";
+    };
+  };
+})
