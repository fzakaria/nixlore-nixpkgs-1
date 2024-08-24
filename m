From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] mawk: rework
Date: Sat, 24 Aug 2024 14:00:54 +0000
Message-ID: <337017.patch.225156651315@nixpkgs.nixlore.dev>
In-Reply-To: <337017@nixpkgs.nixlore.dev>
References: <337017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337017/commits/225156651315638104af9ba764dcf823a8b182fd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs design pattern
- get rid of nested with
- nixfmt-rfc-style
---
 pkgs/by-name/ma/mawk/package.nix | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ma/mawk/package.nix b/pkgs/by-name/ma/mawk/package.nix
index 700b20c2178c..ce9c776b5c1d 100644
--- a/pkgs/by-name/ma/mawk/package.nix
+++ b/pkgs/by-name/ma/mawk/package.nix
@@ -1,25 +1,31 @@
-{ lib, stdenv, fetchurl, buildPackages }:
+{
+  lib,
+  buildPackages,
+  fetchurl,
+  stdenv,
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mawk";
   version = "1.3.4-20240622";
 
   src = fetchurl {
     urls = [
-      "ftp://ftp.invisible-island.net/mawk/mawk-${version}.tgz"
-      "https://invisible-mirror.net/archives/mawk/mawk-${version}.tgz"
+      "https://invisible-mirror.net/archives/mawk/mawk-${finalAttrs.version}.tgz"
+      "ftp://ftp.invisible-island.net/mawk/mawk-${finalAttrs.version}.tgz"
     ];
-    sha256 = "sha256-TpF+h6ep+692mVeEpLC13A3ZVLl30JgwMPePagexp2U=";
+    hash = "sha256-TpF+h6ep+692mVeEpLC13A3ZVLl30JgwMPePagexp2U=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
 
-  meta = with lib; {
+  meta = {
+    homepage = "https://invisible-island.net/mawk/mawk.html";
+    changelog = "https://invisible-island.net/mawk/CHANGES";
     description = "Interpreter for the AWK Programming Language";
+    license = lib.licenses.gpl2Only;
     mainProgram = "mawk";
-    homepage = "https://invisible-island.net/mawk/mawk.html";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ ehmry ];
-    platforms = with platforms; unix;
+    maintainers = with lib.maintainers; [ ehmry ];
+    platforms = lib.platforms.unix;
   };
-}
+})
