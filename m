From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libguestfs: 1.54.1 -> 1.56.1
Date: Tue, 15 Jul 2025 12:05:41 +0000
Message-ID: <425404.patch.c46504674df1@nixpkgs.nixlore.dev>
In-Reply-To: <425404@nixpkgs.nixlore.dev>
References: <425404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425404/commits/c46504674df1bda762f474f5bf989313e8a8de59
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://libguestfs.org/guestfs-release-notes-1.56.1.html
https://github.com/libguestfs/libguestfs/compare/refs/tags/v1.54.1...refs/tags/v1.56.1
---
 pkgs/by-name/li/libguestfs/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index 229183b0dd4c..7f1518f1e1b5 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -11,8 +11,6 @@
   cpio,
   gperf,
   cdrkit,
-  flex,
-  bison,
   qemu,
   pcre2,
   augeas,
@@ -29,10 +27,9 @@
   db,
   gmp,
   readline,
-  file,
   numactl,
   libapparmor,
-  jansson,
+  json_c,
   getopt,
   perlPackages,
   python3,
@@ -48,11 +45,11 @@ assert appliance == null || lib.isDerivation appliance;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libguestfs";
-  version = "1.54.1";
+  version = "1.56.1";
 
   src = fetchurl {
     url = "https://libguestfs.org/download/${lib.versions.majorMinor finalAttrs.version}-stable/libguestfs-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-bj/GrBkmdfe8KEClYbs2o209Wo36f4jqL1P4z2AqF34=";
+    hash = "sha256-nK3VUK4xLy/+JDt3N9P0bVa+71Ob7IODyoyw0/32LvU=";
   };
 
   strictDeps = true;
@@ -60,10 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
     [
       autoreconfHook
       removeReferencesTo
-      bison
       cdrkit
       cpio
-      flex
       getopt
       gperf
       makeWrapper
@@ -86,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libxcrypt
     ncurses
-    jansson
+    json_c
     pcre2
     augeas
     libxml2
@@ -100,7 +95,6 @@ stdenv.mkDerivation (finalAttrs: {
     libvirt
     gmp
     readline
-    file
     hivex
     db
     numactl
@@ -111,7 +105,6 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
     ocamlPackages.ocamlbuild
     ocamlPackages.ocaml_libvirt
-    ocamlPackages.ounit
     ocamlPackages.augeas
     ocamlPackages.ocamlbuild
   ] ++ lib.optional javaSupport jdk;
@@ -194,6 +187,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl21Plus
     ];
     homepage = "https://libguestfs.org/";
+    changelog = "https://libguestfs.org/guestfs-release-notes-${lib.versions.majorMinor finalAttrs.version}.1.html";
     maintainers = with lib.maintainers; [
       offline
       lukts30
