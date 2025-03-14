From: "George" <squawkykaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] pakku: use new formatter
Date: Fri, 14 Mar 2025 22:16:40 +0000
Message-ID: <389959.patch.919cb0d4902c@nixpkgs.nixlore.dev>
In-Reply-To: <389959@nixpkgs.nixlore.dev>
References: <389959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389959/commits/919cb0d4902c336fa1a826bd92b1d45251277370
X-GitHub-Login: Squawkykaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pakku/package.nix | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pa/pakku/package.nix b/pkgs/by-name/pa/pakku/package.nix
index 783f7bc5f528..595f4f8c3af3 100644
--- a/pkgs/by-name/pa/pakku/package.nix
+++ b/pkgs/by-name/pa/pakku/package.nix
@@ -1,9 +1,19 @@
-{ lib, stdenv, fetchFromGitHub, gradle, makeWrapper, jdk17, pakku, jre }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gradle,
+  makeWrapper,
+  jdk17,
+  pakku,
+  jre,
+}:
 let
   pname = "pakku";
   version = "0.26.0";
 
-in stdenv.mkDerivation {
+in
+stdenv.mkDerivation {
   inherit pname version;
 
   src = fetchFromGitHub {
@@ -13,7 +23,10 @@ in stdenv.mkDerivation {
     hash = "sha256-TQDHf6Kr6SEPyxAhA5jK3rDIZJKg2qCK41a1NnU8PxA=";
   };
 
-  nativeBuildInputs = [ gradle makeWrapper ];
+  nativeBuildInputs = [
+    gradle
+    makeWrapper
+  ];
 
   mitmCache = gradle.fetchDeps {
     inherit pname;
@@ -37,11 +50,13 @@ in stdenv.mkDerivation {
   '';
 
   meta = with lib; {
-    description =
-      "A multiplatform modpack manager for Minecraft: Java Edition.";
+    description = "A multiplatform modpack manager for Minecraft: Java Edition.";
     homepage = "https://github.com/juraj-hrivnak/Pakku";
 
-    sourceProvenance = with sourceTypes; [ fromSource binaryBytecode ];
+    sourceProvenance = with sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
     license = licenses.eupl12;
     mainProgram = "pakku";
     maintainers = [ maintainers.Squawkykaka ];
