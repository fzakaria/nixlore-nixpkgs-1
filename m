From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiledb: update build dependencies
Date: Fri, 25 Apr 2025 10:56:12 +0000
Message-ID: <401707.patch.ad9ccb584a2b@nixpkgs.nixlore.dev>
In-Reply-To: <401707@nixpkgs.nixlore.dev>
References: <401707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401707/commits/ad9ccb584a2bf0050504ed0e09b88be13fcb983c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiledb/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ti/tiledb/package.nix b/pkgs/by-name/ti/tiledb/package.nix
index 9de861f6204c..5454d074713a 100644
--- a/pkgs/by-name/ti/tiledb/package.nix
+++ b/pkgs/by-name/ti/tiledb/package.nix
@@ -8,7 +8,7 @@
   bzip2,
   zstd,
   spdlog,
-  tbb,
+  tbb_2022_0,
   openssl,
   boost,
   libpqxx,
@@ -22,7 +22,6 @@
   libpng,
   file,
   runCommand,
-  catch2,
   useAVX2 ? stdenv.hostPlatform.avx2Support,
 }:
 
@@ -32,6 +31,8 @@ let
     chmod -R +w $out
     cp -r ${rapidcheck.dev}/* $out
   '';
+  catch2 = catch2_3;
+  tbb = tbb_2022_0;
 in
 stdenv.mkDerivation rec {
   pname = "tiledb";
@@ -67,7 +68,7 @@ stdenv.mkDerivation rec {
   ] ++ lib.optional (!useAVX2) "-DCOMPILER_SUPPORTS_AVX2=FALSE";
 
   nativeBuildInputs = [
-    catch2_3
+    catch2
     clang-tools
     cmake
     python3
@@ -90,9 +91,6 @@ stdenv.mkDerivation rec {
     catch2
   ];
 
-  # fatal error: catch.hpp: No such file or directory
-  doCheck = false;
-
   nativeCheckInputs = [
     gtest
     catch2
