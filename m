From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libpg_query: format
Date: Mon, 16 Dec 2024 19:16:24 +0000
Message-ID: <365668.patch.ed9b7d3d9e9b@nixpkgs.nixlore.dev>
In-Reply-To: <365668@nixpkgs.nixlore.dev>
References: <365668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365668/commits/ed9b7d3d9e9b32621f573d7b333d28ecc13706c0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpg_query/package.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libpg_query/package.nix b/pkgs/by-name/li/libpg_query/package.nix
index 46920c977cbc..293504c5d9bc 100644
--- a/pkgs/by-name/li/libpg_query/package.nix
+++ b/pkgs/by-name/li/libpg_query/package.nix
@@ -1,5 +1,10 @@
-{ lib, stdenv, fetchFromGitHub, which, squawk }:
-
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  which,
+  squawk,
+}:
 stdenv.mkDerivation rec {
   pname = "libpg_query";
   version = "16-5.1.0";
@@ -13,7 +18,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ which ];
 
-  makeFlags = [ "build" "build_shared" ];
+  makeFlags = [
+    "build"
+    "build_shared"
+  ];
 
   installPhase = ''
     install -Dm644 -t $out/lib libpg_query.a
@@ -22,18 +30,19 @@ stdenv.mkDerivation rec {
   '';
 
   doCheck = true;
+
   checkTarget = "test";
 
   passthru.tests = {
     inherit squawk;
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/pganalyze/libpg_query";
     description = "C library for accessing the PostgreSQL parser outside of the server environment";
     changelog = "https://github.com/pganalyze/libpg_query/blob/${version}/CHANGELOG.md";
-    license = licenses.bsd3;
-    platforms = platforms.unix;
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
     maintainers = [ ];
   };
 }
