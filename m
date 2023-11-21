From: "Brandon Owen" <brandon.owen@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiledb: 2.3.3 -> 2.18.0
Date: Tue, 21 Nov 2023 04:37:55 +0000
Message-ID: <268865.patch.018d30a619f2@nixpkgs.nixlore.dev>
In-Reply-To: <268865@nixpkgs.nixlore.dev>
References: <268865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268865/commits/018d30a619f2f4d9c347aa27aff7d336e98e05de
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Brandon Owen <brandon.owen@hotmail.com>
---
 pkgs/development/libraries/tiledb/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
index ea41b8156f7f..3e27378a2471 100644
--- a/pkgs/development/libraries/tiledb/default.nix
+++ b/pkgs/development/libraries/tiledb/default.nix
@@ -11,30 +11,37 @@
 , openssl
 , boost
 , libpqxx
+, git
 , clang-tools
 , catch2
 , python3
 , gtest
 , doxygen
+, ninja
+, curl
+, zip
+, unzip
 , fixDarwinDylibNames
 , useAVX2 ? stdenv.hostPlatform.avx2Support
 }:
 
 stdenv.mkDerivation rec {
   pname = "tiledb";
-  version = "2.8.3";
+  version = "2.18.0";
 
   src = fetchFromGitHub {
     owner = "TileDB-Inc";
     repo = "TileDB";
     rev = version;
-    hash = "sha256-HKMVwrPnk9/mukH3mJ2LEAvA9LBF4PcgBZjbbLhO9qU=";
+    hash = "sha256-2tSk1VFY+iIgzThZ7Ruy6xDpRZDn0sG3OJgaqqgDpGw=";
+    fetchSubmodules = true;
   };
 
   # (bundled) blosc headers have a warning on some archs that it will be using
   # unaccelerated routines.
   cmakeFlags = [
     "-DTILEDB_WERROR=0"
+    "-DCMAKE_MAKE_PROGRAM=ninja"
   ] ++ lib.optional (!useAVX2) "-DCOMPILER_SUPPORTS_AVX2=FALSE";
 
   nativeBuildInputs = [
@@ -42,6 +49,10 @@ stdenv.mkDerivation rec {
     cmake
     python3
     doxygen
+    ninja
+    curl
+    zip
+    unzip
   ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
 
   nativeCheckInputs = [
@@ -59,6 +70,7 @@ stdenv.mkDerivation rec {
     openssl
     boost
     libpqxx
+    git
   ];
 
   # emulate the process of pulling catch down
