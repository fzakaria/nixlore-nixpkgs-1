From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] opencollada: formatting
Date: Thu, 20 Mar 2025 15:53:40 +0000
Message-ID: <391594.patch.e6bcd21f1f79@nixpkgs.nixlore.dev>
In-Reply-To: <391594@nixpkgs.nixlore.dev>
References: <391594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391594/commits/e6bcd21f1f792390ed20c73c296cb1f8b0116e44
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alphabetize params, reorder attrs to be more idiomatic, adjust spacing.
---
 pkgs/by-name/op/opencollada/package.nix | 34 ++++++++++++-------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/op/opencollada/package.nix b/pkgs/by-name/op/opencollada/package.nix
index 2e12e13f56c4..274c258ca85c 100644
--- a/pkgs/by-name/op/opencollada/package.nix
+++ b/pkgs/by-name/op/opencollada/package.nix
@@ -1,18 +1,17 @@
 {
-  lib,
-  stdenv,
+  cmake,
+  darwin,
   fetchFromGitHub,
   fetchurl,
-  cmake,
-  pkg-config,
+  lib,
   libxml2,
   pcre,
-  darwin,
+  pkg-config,
+  stdenv,
 }:
 
 stdenv.mkDerivation rec {
   pname = "opencollada";
-
   version = "1.6.68";
 
   src = fetchFromGitHub {
@@ -32,10 +31,22 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  postPatch =
+    ''
+      # Drop blanket -Werror as it tends to fail on newer toolchain for
+      # minor warnings. In this case it was gcc-13 build failure.
+      substituteInPlace DAEValidator/CMakeLists.txt --replace-fail ' -Werror"' '"'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace GeneratedSaxParser/src/GeneratedSaxParserUtils.cpp \
+        --replace math.h cmath
+    '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
+
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin (
     with darwin.apple_sdk.frameworks; [ AGL ]
   );
@@ -45,17 +56,6 @@ stdenv.mkDerivation rec {
     pcre
   ];
 
-  postPatch =
-    ''
-      # Drop blanket -Werror as it tends to fail on newer toolchain for
-      # minor warnings. In this case it was gcc-13 build failure.
-      substituteInPlace DAEValidator/CMakeLists.txt --replace-fail ' -Werror"' '"'
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace GeneratedSaxParser/src/GeneratedSaxParserUtils.cpp \
-        --replace math.h cmath
-    '';
-
   meta = {
     description = "Library for handling the COLLADA file format";
     homepage = "https://github.com/KhronosGroup/OpenCOLLADA/";
