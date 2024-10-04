From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/30] guile-cairo: refactor
Date: Fri, 04 Oct 2024 16:38:17 +0000
Message-ID: <346464.patch.cb6dec17df5e@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/cb6dec17df5e8e969f064e193a4c31b9238d6b36
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixfmt-rfc-style
- fetchFromSavannah
- finalAttrs
- strictDeps
  - plus fixups - guile at nativeBuildInputs
- get rid of nested with at meta
---
 pkgs/by-name/gu/guile-cairo/package.nix | 49 +++++++++++++++----------
 1 file changed, 30 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/gu/guile-cairo/package.nix b/pkgs/by-name/gu/guile-cairo/package.nix
index 3ed308de46b1..181a984906a8 100644
--- a/pkgs/by-name/gu/guile-cairo/package.nix
+++ b/pkgs/by-name/gu/guile-cairo/package.nix
@@ -1,37 +1,48 @@
-{ lib
-, stdenv
-, fetchurl
-, cairo
-, expat
-, guile
-, guile-lib
-, pkg-config
+{
+  lib,
+  autoreconfHook,
+  cairo,
+  expat,
+  fetchFromSavannah,
+  guile,
+  guile-lib,
+  pkg-config,
+  stdenv,
+  texinfo,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "guile-cairo";
   version = "1.11.2";
 
-  src = fetchurl {
-    url = "mirror://savannah/${pname}/${pname}-${version}.tar.gz";
-    hash = "sha256-YjLU3Cxb2dMxE5s7AfQ0PD4fucp4mDYaaZIGcwlBoHs=";
+  src = fetchFromSavannah {
+    repo = "guile-cairo";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-fPK5sMHnqmj/2BcY16uy7IUO/aSsWVwnSplZowCEdZA=";
   };
 
   nativeBuildInputs = [
+    autoreconfHook
+    guile
     pkg-config
+    texinfo
   ];
+
   buildInputs = [
     cairo
     expat
     guile
   ];
 
+  nativeCheckInputs = [ guile-lib ];
+
+  doCheck = true; # Cannot find unit-test module from guile-lib
+
   enableParallelBuilding = true;
 
-  doCheck = false; # Cannot find unit-test module from guile-lib
-  nativeCheckInputs = [ guile-lib ];
+  strictDeps = true;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.nongnu.org/guile-cairo/";
     description = "Cairo bindings for GNU Guile";
     longDescription = ''
@@ -43,8 +54,8 @@ stdenv.mkDerivation rec {
       maintained graphics library with all of the benefits of Scheme: memory
       management, exceptions, macros, and a dynamic programming environment.
     '';
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ vyp ];
-    platforms = guile.meta.platforms;
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ vyp ];
+    inherit (guile.meta) platforms;
   };
-}
+})
