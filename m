From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] naev: 0.11.5 -> 0.12.4
Date: Sat, 10 May 2025 01:25:34 +0000
Message-ID: <405748.patch.ce7762236b59@nixpkgs.nixlore.dev>
In-Reply-To: <405748@nixpkgs.nixlore.dev>
References: <405748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405748/commits/ce7762236b590b7877c2d070192faca6bc1c4db8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naev/package.nix | 55 ++++++++++++++++++++++++++------
 1 file changed, 45 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/na/naev/package.nix b/pkgs/by-name/na/naev/package.nix
index e94414ba8bc2..655f5b1725b4 100644
--- a/pkgs/by-name/na/naev/package.nix
+++ b/pkgs/by-name/na/naev/package.nix
@@ -1,9 +1,14 @@
 {
   lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  unzip,
+  pkg-config,
+  python3,
   SDL2,
   SDL2_image,
   enet,
-  fetchFromGitHub,
   freetype,
   glpk,
   intltool,
@@ -19,21 +24,39 @@
   openblas,
   pcre2,
   physfs,
-  pkg-config,
-  python3,
-  stdenv,
   suitesparse,
+  libyaml,
+  cmark,
+  dbus,
 }:
 
-stdenv.mkDerivation rec {
+let
+  lyaml = fetchFromGitHub {
+    owner = "gvvaughan";
+    repo = "lyaml";
+    tag = "v6.2.8";
+    hash = "sha256-ADLXi38sAs9ifQ4HJoYzgdp/dw0axGmVCtqJjpqWcmQ=";
+  };
+  nativefiledialog-extended = fetchFromGitHub {
+    owner = "btzy";
+    repo = "nativefiledialog-extended";
+    tag = "v1.2.1";
+    hash = "sha256-GwT42lMZAAKSJpUJE6MYOpSLKUD5o9nSe9lcsoeXgJY=";
+  };
+  nativefiledialog-extended-patch = fetchurl {
+    url = "https://wrapdb.mesonbuild.com/v2/nativefiledialog-extended_1.2.1-1/get_patch";
+    hash = "sha256-BEouiB2HTVWokrYc9VOqdnjRwPBs+us5obQ/NMqXawk=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "naev";
-  version = "0.11.5";
+  version = "0.12.4";
 
   src = fetchFromGitHub {
     owner = "naev";
     repo = "naev";
-    rev = "v${version}";
-    hash = "sha256-vdPkACgLGSTb9E/HZR5KoXn/fro0iHV7hX9kJim1j/M=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CnpxgHliJK29H4QKDvRp/e0tssTuIZy8hcwQO0tInbg=";
     fetchSubmodules = true;
   };
 
@@ -54,6 +77,9 @@ stdenv.mkDerivation rec {
     pcre2
     physfs
     suitesparse
+    libyaml
+    cmark
+    dbus
   ];
 
   nativeBuildInputs = [
@@ -67,6 +93,7 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     intltool
+    unzip
   ];
 
   mesonFlags = [
@@ -76,13 +103,21 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch = ''
-    patchShebangs --build dat/outfits/bioship/generate.py utils/build/*.py utils/*.py
+    patchShebangs --build dat/outfits/bioship/generate.py utils/build/*.py utils/*.py dat/naevpedia/ships/ships.py dat/naevpedia/outfits/outfits.py
 
     # Add a missing include to fix the build against luajit-2.1.1741730670.
     # Otherwise the build fails as:
     #   src/lutf8lib.c:421:22: error: 'INT_MAX' undeclared (first use in this function)
     # TODO: drop after 0.12.3 release
     sed -i '1i#include <limits.h>' src/lutf8lib.c
+    cp -r ${lyaml} subprojects/lyaml-6.2.8
+    chmod -R +w subprojects/lyaml-6.2.8
+    cp -r subprojects/packagefiles/lyaml/* subprojects/lyaml-6.2.8
+    cp -r ${nativefiledialog-extended} subprojects/nativefiledialog-extended-1.2.1
+    chmod -R +w subprojects/nativefiledialog-extended-1.2.1
+    tmp=$(mktemp -d)
+    unzip ${nativefiledialog-extended-patch} -d $tmp
+    cp -r $tmp/*/* subprojects/nativefiledialog-extended-1.2.1
   '';
 
   meta = {
@@ -93,4 +128,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ ralismark ];
     platforms = lib.platforms.linux;
   };
-}
+})
