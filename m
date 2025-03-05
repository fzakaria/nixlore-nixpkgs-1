From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tarlz: 0.26 -> 0.27.1
Date: Wed, 05 Mar 2025 10:14:11 +0000
Message-ID: <387252.patch.59974ca0a93c@nixpkgs.nixlore.dev>
In-Reply-To: <387252@nixpkgs.nixlore.dev>
References: <387252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387252/commits/59974ca0a93c29f546bbf5a7ba2a8f27f0871109
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tarlz/package.nix | 36 ++++++++++++++++++++++---------
 1 file changed, 26 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ta/tarlz/package.nix b/pkgs/by-name/ta/tarlz/package.nix
index c5ead9ce765a..b6c1be7bafd4 100644
--- a/pkgs/by-name/ta/tarlz/package.nix
+++ b/pkgs/by-name/ta/tarlz/package.nix
@@ -1,30 +1,46 @@
-{ lib, stdenv, fetchurl, lzip, lzlib, texinfo }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  lzip,
+  lzlib,
+  texinfo,
+  versionCheckHook,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tarlz";
-  version = "0.26";
-  outputs = [ "out" "man" "info" ];
+  version = "0.27.1";
+  outputs = [
+    "out"
+    "man"
+    "info"
+  ];
 
-  nativeBuildInputs = [ lzip texinfo ];
+  nativeBuildInputs = [
+    lzip
+    texinfo
+    versionCheckHook
+  ];
   buildInputs = [ lzlib ];
 
   src = fetchurl {
-    url = "mirror://savannah/lzip/tarlz/tarlz-${version}.tar.lz";
-    hash = "sha256-U/4FXvcDSFcJddIgzq1WNvkXXwwHu+yORQuv8YuZmOQ=";
+    url = "mirror://savannah/lzip/tarlz/tarlz-${finalAttrs.version}.tar.lz";
+    sha256 = "7091968e8f9b5333730e7a558ebf5aa9089d9f0528e6aea994c6f24a9d46a03f";
   };
 
   enableParallelBuilding = true;
   makeFlags = [ "CXX:=$(CXX)" ];
 
   doCheck = false; # system clock issues
+  doInstallCheck = true;
 
   meta = with lib; {
     homepage = "https://www.nongnu.org/lzip/tarlz.html";
-    description =
-      "Massively parallel combined implementation of the tar archiver and the lzip compressor";
+    description = "Massively parallel combined implementation of the tar archiver and the lzip compressor";
     license = licenses.gpl2Plus;
     platforms = platforms.all;
     maintainers = with maintainers; [ ehmry ];
     mainProgram = "tarlz";
   };
-}
+})
