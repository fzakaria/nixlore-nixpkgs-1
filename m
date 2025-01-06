From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] isa-l: 2.31.0-unstable-2024-04-25 -> 2.31.1
Date: Mon, 06 Jan 2025 16:21:48 +0000
Message-ID: <371486.patch.42b3d30e318e@nixpkgs.nixlore.dev>
In-Reply-To: <371486@nixpkgs.nixlore.dev>
References: <371486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371486/commits/42b3d30e318e2c8670cb96bc1cf965d576b24487
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/intel/isa-l/compare/dbaf284e112bea1b90983772a3164e794b923aaf...v2.31.1

Changelog: https://github.com/intel/isa-l/releases/tag/v2.31.1
---
 pkgs/by-name/is/isa-l/package.nix | 29 +++++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/is/isa-l/package.nix b/pkgs/by-name/is/isa-l/package.nix
index ea4a682f05f6..587ba745ad97 100644
--- a/pkgs/by-name/is/isa-l/package.nix
+++ b/pkgs/by-name/is/isa-l/package.nix
@@ -2,21 +2,29 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  runCommand,
+
+  # nativeBuildInputs
+  nasm,
   autoreconfHook,
+
+  versionCheckHook,
+
+  # passthru
+  runCommand,
   nix,
-  nasm,
+  pkgs,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "isa-l";
-  version = "2.31.0-unstable-2024-04-25";
+  version = "2.31.1";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "isa-l";
-    rev = "dbaf284e112bea1b90983772a3164e794b923aaf";
-    sha256 = "sha256-eM1K3uObb4eZq0nSfafltp5DuZIDwknUYj9CdLn14lY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pv0Aq1Yp/NkGN7KXJ4oQMSG36k5v9YnsELuATl86Zp4=";
   };
 
   nativeBuildInputs = [
@@ -28,6 +36,13 @@ stdenv.mkDerivation (finalAttrs: {
     export AS=nasm
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/igzip";
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
   passthru = {
     tests = {
       igzip =
@@ -42,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
                   nativeBuildInputs = [ nix ];
                 }
                 ''
-                  nix nar --extra-experimental-features nix-command pack ${../../../../lib} > "$out"
+                  nix nar --extra-experimental-features nix-command pack ${pkgs.path + "/lib"} > "$out"
                 '';
             meta = {
               description = "Cross validation of igzip provided by isa-l with gzip";
@@ -68,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
             touch "$out"
           '';
     };
+    updateScript = gitUpdater { rev-prefix = "v"; };
   };
 
   meta = {
@@ -75,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "igzip";
     license = lib.licenses.bsd3;
     homepage = "https://github.com/intel/isa-l";
+    changelog = "https://github.com/intel/isa-l/releases/tag/v${finalAttrs.version}";
     maintainers = with lib.maintainers; [ jbedo ];
     platforms = lib.platforms.all;
   };
