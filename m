From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nbd: 3.25 -> 3.26.1
Date: Sun, 10 Mar 2024 15:18:53 +0000
Message-ID: <294758.patch.832fcc861041@nixpkgs.nixlore.dev>
In-Reply-To: <294758@nixpkgs.nixlore.dev>
References: <294758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294758/commits/832fcc8610417e203dc49f5850c6268bc863e7f6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NetworkBlockDevice/nbd/compare/nbd-3.25...nbd-3.26.1
---
 pkgs/tools/networking/nbd/default.nix | 49 +++++++++++++++++----------
 1 file changed, 32 insertions(+), 17 deletions(-)

diff --git a/pkgs/tools/networking/nbd/default.nix b/pkgs/tools/networking/nbd/default.nix
index ebef277feb21..53478b9f76bd 100644
--- a/pkgs/tools/networking/nbd/default.nix
+++ b/pkgs/tools/networking/nbd/default.nix
@@ -1,11 +1,17 @@
 { lib
 , stdenv
-, fetchurl
-, fetchpatch
+, fetchFromGitHub
+, autoreconfHook
+, autoconf-archive
 , pkg-config
 , glib
 , which
 , bison
+, flex
+, opensp
+, docbook2x
+, docbook_sgml_dtd_41
+, docbook_sgml_dtd_45
 , nixosTests
 , libnl
 , linuxHeaders
@@ -14,26 +20,29 @@
 
 stdenv.mkDerivation rec {
   pname = "nbd";
-  version = "3.25";
+  version = "3.26.1";
 
-  src = fetchurl {
-    url = "https://github.com/NetworkBlockDevice/nbd/releases/download/nbd-${version}/nbd-${version}.tar.xz";
-    hash = "sha256-9cj9D8tXsckmWU0OV/NWQy7ghni+8dQNCI8IMPDL3Qo=";
+  src = fetchFromGitHub {
+    owner = "NetworkBlockDevice";
+    repo = "nbd";
+    rev = "refs/tags/nbd-${version}";
+    hash = "sha256-dFc96AL30kN9epJQbfEqJ6MM+qVFvwy721w3jy3mbTw=";
   };
 
-  patches = [
-    # fix port setting from nbdtab
-    # https://github.com/NetworkBlockDevice/nbd/pull/154
-    (fetchpatch {
-      url = "https://github.com/NetworkBlockDevice/nbd/commit/915444bc0b8a931d32dfb755542f4bd1d37f1449.patch";
-      hash = "sha256-6z+c2cXhY92WPDqRO6AJ5BBf1N38yTgOE1foduIr5Dg=";
-    })
-  ];
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail "m4_esyscmd(support/genver.sh | tr -d '\n')" "$version"
+    substituteInPlace man/Makefile.am \
+      --replace-fail "docbook2man" "docbook2man --sgml"
+  '';
 
   nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
     pkg-config
-    which
     bison
+    flex
+    docbook2x # docbook2man
   ];
 
   buildInputs = [
@@ -48,8 +57,14 @@ stdenv.mkDerivation rec {
     "--sysconfdir=/etc"
   ];
 
-  # ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration";
+  env = {
+    # ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
+    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration";
+    SGML_CATALOG_FILES = lib.concatStringsSep ":" [
+      "${docbook_sgml_dtd_41}/sgml/dtd/docbook-4.1/docbook.cat"
+      "${docbook_sgml_dtd_45}/sgml/dtd/docbook-4.5/docbook.cat"
+    ];
+  };
 
   doCheck = !stdenv.isDarwin;
 
