From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cvs: refactor and adopt
Date: Thu, 10 Oct 2024 15:43:00 +0000
Message-ID: <347762.patch.3de3a8032b3f@nixpkgs.nixlore.dev>
In-Reply-To: <347762@nixpkgs.nixlore.dev>
References: <347762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347762/commits/3de3a8032b3f570be76e338d163d893fb3c10603
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- hammer
- nixfmt-rfc-style
- finalAttrs
- no nested with
- meta.mainProgram
---
 pkgs/by-name/cv/cvs/package.nix | 52 +++++++++++++++++++++------------
 1 file changed, 33 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/cv/cvs/package.nix b/pkgs/by-name/cv/cvs/package.nix
index 7ec801503f76..882ad7737bf5 100644
--- a/pkgs/by-name/cv/cvs/package.nix
+++ b/pkgs/by-name/cv/cvs/package.nix
@@ -1,12 +1,18 @@
-{ lib, stdenv, fetchurl, fetchpatch, nano }:
+{
+  lib,
+  fetchpatch,
+  fetchurl,
+  nano,
+  stdenv,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cvs";
   version = "1.12.13";
 
   src = fetchurl {
-    url = "mirror://savannah/cvs/source/feature/${version}/cvs-${version}.tar.bz2";
-    sha256 = "0pjir8cwn0087mxszzbsi1gyfc6373vif96cw4q3m1x6p49kd1bq";
+    url = "mirror://savannah/cvs/source/feature/${finalAttrs.version}/cvs-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-eIU2E7mmhzow4cwkF/c4wzDnX4h6/a97PQgAyxnKUV4=";
   };
 
   patches = [
@@ -15,19 +21,14 @@ stdenv.mkDerivation rec {
     ./CVE-2017-12836.patch
     (fetchpatch {
       url = "https://raw.githubusercontent.com/Homebrew/formula-patches/24118ec737c7/cvs/vasnprintf-high-sierra-fix.diff";
-      sha256 = "1ql6aaia7xkfq3vqhlw5bd2z2ywka82zk01njs1b2szn699liymg";
+      hash = "sha256-r/pIUzL2a7GCljaA+QVSk3vxRVuFU4j3wG72o6JShuI=";
     })
   ];
 
-  hardeningDisable = [ "fortify" "format" ];
-
-  preConfigure = ''
-    # Apply the Debian patches.
-    for p in "debian/patches/"*; do
-      echo "applying \`$p' ..."
-      patch --verbose -p1 < "$p"
-    done
-  '';
+  hardeningDisable = [
+    "fortify"
+    "format"
+  ];
 
   configureFlags = [
     "--with-editor=${nano}/bin/nano"
@@ -46,10 +47,23 @@ stdenv.mkDerivation rec {
 
   doCheck = false; # fails 1 of 1 tests
 
-  meta = with lib; {
+  preConfigure = ''
+    # Apply the Debian patches.
+    for p in "debian/patches/"*; do
+      echo "applying \`$p' ..."
+      patch --verbose -p1 < "$p"
+    done
+  '';
+
+  meta = {
     homepage = "http://cvs.nongnu.org";
-    description = "Concurrent Versions System - a source control system";
-    license = licenses.gpl2Plus; # library is GPLv2, main is GPLv1
-    platforms = platforms.all;
+    description = "Concurrent Versions System";
+    license = with lib.licenses; [
+      gpl1Plus # program
+      gpl2Plus # library
+    ];
+    mainProgram = "cvs";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.all;
   };
-}
+})
