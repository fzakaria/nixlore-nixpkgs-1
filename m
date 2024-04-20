From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] smpq: refactor
Date: Sat, 20 Apr 2024 02:39:22 +0000
Message-ID: <305444.patch.37d8b499a0ef@nixpkgs.nixlore.dev>
In-Reply-To: <305444@nixpkgs.nixlore.dev>
References: <305444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305444/commits/37d8b499a0ef3d9b5807fb5af79df4dfd8c44133
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs
- strictDeps
- no nested with
---
 pkgs/by-name/sm/smpq/package.nix | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sm/smpq/package.nix b/pkgs/by-name/sm/smpq/package.nix
index a1879241bd21..117e05d08735 100644
--- a/pkgs/by-name/sm/smpq/package.nix
+++ b/pkgs/by-name/sm/smpq/package.nix
@@ -1,27 +1,36 @@
-{ lib, stdenv, fetchurl, cmake, stormlib }:
+{
+  lib,
+  cmake,
+  fetchurl,
+  stdenv,
+  stormlib,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "smpq";
   version = "1.6";
 
   src = fetchurl {
-    url = "https://launchpad.net/smpq/trunk/${version}/+download/${pname}_${version}.orig.tar.gz";
-    sha256 = "1jqq5x3b17jy66x3kkf5hs5l322dx2v14djxxrqrnqp8bn5drlmm";
+    url = "https://launchpad.net/smpq/trunk/${finalAttrs.version}/+download/smpq_${finalAttrs.version}.orig.tar.gz";
+    hash = "sha256-tdLcil3oYptx7l02ErboTYhBi4bFzTm6MV6esEYvGMs=";
   };
 
   cmakeFlags = [
-    "-DWITH_KDE=OFF"
+    (lib.cmakeBool "WITH_KDE" false)
   ];
 
   nativeBuildInputs = [ cmake ];
+
   buildInputs = [ stormlib ];
 
-  meta = with lib; {
-    description = "StormLib MPQ archiving utility";
+  strictDeps = true;
+
+  meta = {
     homepage = "https://launchpad.net/smpq";
-    license = licenses.gpl3Only;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ aanderse karolchmist ];
+    description = "StormLib MPQ archiving utility";
+    license = lib.licenses.gpl3Only;
     mainProgram = "smpq";
+    maintainers = with lib.maintainers; [ aanderse karolchmist ];
+    platforms = lib.platforms.all;
   };
-}
+})
