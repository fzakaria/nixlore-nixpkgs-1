From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] csfml: reformat with nixfmt-rfc-style
Date: Thu, 16 May 2024 09:02:55 +0000
Message-ID: <312161.patch.d92cae97191a@nixpkgs.nixlore.dev>
In-Reply-To: <312161@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161/commits/d92cae97191a0d8bd22ebd4e89f048f41ff441e0
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/csfml/default.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/csfml/default.nix b/pkgs/development/libraries/csfml/default.nix
index 6c9d19d99803..12d01d0e0119 100644
--- a/pkgs/development/libraries/csfml/default.nix
+++ b/pkgs/development/libraries/csfml/default.nix
@@ -1,12 +1,18 @@
-{ lib, stdenv, fetchFromGitHub, cmake, sfml }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  sfml,
+}:
 
 stdenv.mkDerivation rec {
   pname = "csfml";
   version = "2.6.0";
   src = fetchFromGitHub {
     owner = "SFML";
-    repo  = "CSFML";
-    rev   = version;
+    repo = "CSFML";
+    rev = version;
     hash = "sha256-wwDHuyh4zMi0XCjIK7dUWiscPA+r8zLEvomuul6nlyQ=";
   };
   nativeBuildInputs = [ cmake ];
@@ -16,7 +22,7 @@ stdenv.mkDerivation rec {
     "-DCSFML_PKGCONFIG_INSTALL_PREFIX=share/pkgconfig"
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://www.sfml-dev.org/";
     description = "Simple and fast multimedia library";
     longDescription = ''
@@ -24,8 +30,8 @@ stdenv.mkDerivation rec {
       It provides access to windowing, graphics, audio and network.
       It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
     '';
-    license = licenses.zlib;
-    maintainers = [ maintainers.jpdoyle ];
-    platforms = platforms.linux;
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ jpdoyle ];
+    platforms = lib.platforms.linux;
   };
 }
