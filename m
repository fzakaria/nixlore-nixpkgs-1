From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblscp: 0.9.4 -> 1.0.0
Date: Fri, 26 Jul 2024 07:42:16 +0000
Message-ID: <330108.patch.e632d1937bc3@nixpkgs.nixlore.dev>
In-Reply-To: <330108@nixpkgs.nixlore.dev>
References: <330108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330108/commits/e632d1937bc3119e2d52525734fab6cb1ffc6010
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/liblscp/default.nix | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/liblscp/default.nix b/pkgs/development/libraries/liblscp/default.nix
index 3364b89c2b7e..97c48cfa2ca2 100644
--- a/pkgs/development/libraries/liblscp/default.nix
+++ b/pkgs/development/libraries/liblscp/default.nix
@@ -1,17 +1,30 @@
-{ lib, stdenv, fetchurl, autoconf, automake, libtool, pkg-config }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  pkg-config,
+}:
 
 stdenv.mkDerivation rec {
   pname = "liblscp";
-  version = "0.9.4";
+  version = "1.0.0";
 
   src = fetchurl {
     url = "https://download.linuxsampler.org/packages/${pname}-${version}.tar.gz";
-    sha256 = "sha256-8+3qHgIv32wfNHHggXID1W8M7pTqji4bHNGob3DTkho=";
+    sha256 = "sha256-ZaPfB3Veg1YCBHieoK9fFqL0tB4PiNsY81oJmn2rd/I=";
   };
 
-  nativeBuildInputs = [ autoconf automake libtool pkg-config ];
+  postPatch = ''
+    # fix prefix to only appear once
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '"''${CONFIG_PREFIX}/' '"'
+  '';
 
-  preConfigure = "make -f Makefile.git";
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
 
   enableParallelBuilding = true;
 
