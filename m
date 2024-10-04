From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/30] guile-reader: refactor
Date: Fri, 04 Oct 2024 16:38:35 +0000
Message-ID: <346464.patch.b88b85ee4d7b@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/b88b85ee4d7bb119ef1e38f0350d9af42c1f3a44
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-reader/package.nix | 45 ++++++++++++------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/gu/guile-reader/package.nix b/pkgs/by-name/gu/guile-reader/package.nix
index 2a9d20f9aefa..80773d957dc6 100644
--- a/pkgs/by-name/gu/guile-reader/package.nix
+++ b/pkgs/by-name/gu/guile-reader/package.nix
@@ -1,11 +1,12 @@
-{ lib
-, stdenv
-, fetchurl
-, gperf
-, guile
-, guile-lib
-, libffi
-, pkg-config
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gperf,
+  guile,
+  guile-lib,
+  libffi,
+  pkg-config,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,9 +18,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-OMK0ROrbuMDKt42QpE7D6/9CvUEMW4SpEBjO5+tk0rs=";
   };
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
+  nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     gperf
     guile
@@ -27,11 +26,13 @@ stdenv.mkDerivation rec {
     libffi
   ];
 
-  env = {
-    GUILE_SITE = "${guile-lib}/${guile.siteDir}";
-  } // lib.optionalAttrs stdenv.cc.isClang {
-    NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
-  };
+  env =
+    {
+      GUILE_SITE = "${guile-lib}/${guile.siteDir}";
+    }
+    // lib.optionalAttrs stdenv.cc.isClang {
+      NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+    };
 
   configureFlags = [ "--with-guilemoduledir=$(out)/${guile.siteDir}" ];
 
@@ -39,13 +40,13 @@ stdenv.mkDerivation rec {
     homepage = "https://www.nongnu.org/guile-reader/";
     description = "Simple framework for building readers for GNU Guile";
     longDescription = ''
-       Guile-Reader is a simple framework for building readers for GNU Guile.
+      Guile-Reader is a simple framework for building readers for GNU Guile.
 
-       The idea is to make it easy to build procedures that extend Guile's read
-       procedure. Readers supporting various syntax variants can easily be
-       written, possibly by re-using existing "token readers" of a standard
-       Scheme readers. For example, it is used to implement Skribilo's
-       R5RS-derived document syntax.
+      The idea is to make it easy to build procedures that extend Guile's read
+      procedure. Readers supporting various syntax variants can easily be
+      written, possibly by re-using existing "token readers" of a standard
+      Scheme readers. For example, it is used to implement Skribilo's
+      R5RS-derived document syntax.
     '';
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ AndersonTorres ];
