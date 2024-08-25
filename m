From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libbytesize: nixfmt-rfc-style
Date: Sun, 25 Aug 2024 15:24:07 +0000
Message-ID: <337267.patch.487bca6f2909@nixpkgs.nixlore.dev>
In-Reply-To: <337267@nixpkgs.nixlore.dev>
References: <337267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337267/commits/487bca6f29095fd55888ad8eee8e55af334c0ab8
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbytesize/package.nix | 38 ++++++++++++++-----------
 1 file changed, 22 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/li/libbytesize/package.nix b/pkgs/by-name/li/libbytesize/package.nix
index f0af39cc8810..57942d672fba 100644
--- a/pkgs/by-name/li/libbytesize/package.nix
+++ b/pkgs/by-name/li/libbytesize/package.nix
@@ -1,17 +1,18 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, docbook_xml_dtd_43
-, docbook_xsl
-, gettext
-, gmp
-, gtk-doc
-, libxslt
-, mpfr
-, pcre2
-, pkg-config
-, python3
+{
+  lib,
+  autoreconfHook,
+  docbook_xml_dtd_43,
+  docbook_xsl,
+  fetchFromGitHub,
+  gettext,
+  gmp,
+  gtk-doc,
+  libxslt,
+  mpfr,
+  pcre2,
+  pkg-config,
+  python3,
+  stdenv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,7 +26,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-IPBoYcnSQ1/ws3mzPUXxgbetZkXRWrGhtakXaVVFb6U=";
   };
 
-  outputs = [ "out" "dev" "devdoc" "man" ];
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+    "man"
+  ];
 
   nativeBuildInputs = [
     autoreconfHook
@@ -49,8 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/storaged-project/libbytesize";
     description = "Tiny library providing a C 'class' for working with arbitrary big sizes in bytes";
-    mainProgram = "bscalc";
     license = lib.licenses.lgpl2Plus;
+    mainProgram = "bscalc";
     maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.linux;
   };
