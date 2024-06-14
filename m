From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] megatools: refactor
Date: Fri, 14 Jun 2024 18:01:15 +0000
Message-ID: <319867.patch.b64394b4fd2b@nixpkgs.nixlore.dev>
In-Reply-To: <319867@nixpkgs.nixlore.dev>
References: <319867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319867/commits/b64394b4fd2bc9877ca27617ac312998635ec6fc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- get rid of nested with
- split outputs
- remove viric from maintainers
---
 pkgs/by-name/me/megatools/package.nix | 52 +++++++++++++++------------
 1 file changed, 30 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/me/megatools/package.nix b/pkgs/by-name/me/megatools/package.nix
index 2fbd7e88466b..1661b84a15e2 100644
--- a/pkgs/by-name/me/megatools/package.nix
+++ b/pkgs/by-name/me/megatools/package.nix
@@ -1,32 +1,35 @@
-{ lib
-, stdenv
-, fetchgit
-, asciidoc
-, docbook_xml_dtd_45
-, docbook2x
-, libxml2
-, meson
-, ninja
-, pkg-config
-, curl
-, glib
-, fuse
+{
+  lib,
+  asciidoc,
+  curl,
+  docbook2x,
+  docbook_xml_dtd_45,
+  fetchgit,
+  fuse,
+  glib,
+  libxml2,
+  meson,
+  ninja,
+  pkg-config,
+  stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "megatools";
   version = "1.11.0";
 
   src = fetchgit {
     url = "https://megous.com/git/megatools";
-    rev = version;
-    sha256 = "sha256-Q9hMJBQBenufubbmeAw8Q8w+Oo+UcZLWathKNDwTv3s=";
+    rev = finalAttrs.version;
+    hash = "sha256-Q9hMJBQBenufubbmeAw8Q8w+Oo+UcZLWathKNDwTv3s=";
   };
 
+  outputs = [ "out" "doc" "man" ];
+
   nativeBuildInputs = [
     asciidoc
-    docbook_xml_dtd_45
     docbook2x
+    docbook_xml_dtd_45
     libxml2
     meson
     ninja
@@ -36,16 +39,21 @@ stdenv.mkDerivation rec {
   buildInputs = [
     curl
     glib
-  ] ++ lib.optionals stdenv.isLinux [ fuse ];
+  ] ++ lib.optionals stdenv.isLinux [
+    fuse
+  ];
 
   enableParallelBuilding = true;
+
   strictDeps = true;
 
-  meta = with lib; {
+  meta = {
     description = "Command line client for Mega.co.nz";
     homepage = "https://megatools.megous.com/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ viric AndersonTorres ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "megatools";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
   };
 }
+)
