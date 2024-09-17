From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libspatialindex: nixfmt-rfc-style
Date: Tue, 17 Sep 2024 17:44:40 +0000
Message-ID: <342589.patch.a5599c35f17f@nixpkgs.nixlore.dev>
In-Reply-To: <342589@nixpkgs.nixlore.dev>
References: <342589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342589/commits/a5599c35f17f682763cf078751968e00f17ea4e8
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libspatialindex/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libspatialindex/package.nix b/pkgs/by-name/li/libspatialindex/package.nix
index e8cce6133c1f..ead9fe2b09e0 100644
--- a/pkgs/by-name/li/libspatialindex/package.nix
+++ b/pkgs/by-name/li/libspatialindex/package.nix
@@ -1,4 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, cmake, fixDarwinDylibNames }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  fixDarwinDylibNames,
+}:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libspatialindex";
@@ -35,11 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
     install_name_tool -change "@rpath/libspatialindex.7.dylib" "$out/lib/libspatialindex.7.dylib" $out/lib/libspatialindex_c.dylib
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Extensible spatial index library in C++";
     homepage = "https://libspatialindex.org";
-    license = licenses.mit;
-    maintainers = teams.geospatial.members;
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = lib.teams.geospatial.members;
+    platforms = lib.platforms.unix;
   };
 })
