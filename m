From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] undmg: format
Date: Sat, 03 Aug 2024 10:27:29 +0000
Message-ID: <331962.patch.6c0d3318c54a@nixpkgs.nixlore.dev>
In-Reply-To: <331962@nixpkgs.nixlore.dev>
References: <331962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331962/commits/6c0d3318c54a99306215592ee2073c4f6214adcb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 53774f1026255aa65c31be8cd09e21dda128cfd6)
---
 pkgs/tools/archivers/undmg/default.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/archivers/undmg/default.nix b/pkgs/tools/archivers/undmg/default.nix
index 9fe61d594416..9c28024b56e6 100644
--- a/pkgs/tools/archivers/undmg/default.nix
+++ b/pkgs/tools/archivers/undmg/default.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, fetchFromGitHub, zlib, bzip2, lzfse, pkg-config }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  zlib,
+  bzip2,
+  lzfse,
+  pkg-config,
+}:
 
 stdenv.mkDerivation rec {
   version = "1.1.0";
@@ -13,7 +21,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ zlib bzip2 lzfse ];
+  buildInputs = [
+    zlib
+    bzip2
+    lzfse
+  ];
 
   setupHook = ./setup-hook.sh;
 
@@ -24,7 +36,10 @@ stdenv.mkDerivation rec {
     description = "Extract a DMG file";
     license = licenses.gpl3;
     platforms = platforms.all;
-    maintainers = with maintainers; [ matthewbauer lnl7 ];
+    maintainers = with maintainers; [
+      matthewbauer
+      lnl7
+    ];
     mainProgram = "undmg";
   };
 }
