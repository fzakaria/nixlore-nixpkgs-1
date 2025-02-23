From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sawfish: modernize
Date: Sun, 23 Feb 2025 17:21:57 +0000
Message-ID: <384557.patch.5f960ba9cd36@nixpkgs.nixlore.dev>
In-Reply-To: <384557@nixpkgs.nixlore.dev>
References: <384557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384557/commits/5f960ba9cd36550c83a58382588e940de9505d58
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sawfish/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sa/sawfish/package.nix b/pkgs/by-name/sa/sawfish/package.nix
index 188221601e9c..9474275edf51 100644
--- a/pkgs/by-name/sa/sawfish/package.nix
+++ b/pkgs/by-name/sa/sawfish/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   autoreconfHook,
   gdk-pixbuf-xlib,
   gettext,
@@ -19,15 +19,18 @@
   rep-gtk,
   texinfo,
   which,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sawfish";
   version = "1.13.0";
 
-  src = fetchurl {
-    url = "https://download.tuxfamily.org/sawfish/sawfish_${finalAttrs.version}.tar.xz";
-    hash = "sha256-gWs8W/pMtQjbH8FEifzNAj3siZzxPd6xm8PmXXhyr10=";
+  src = fetchFromGitHub {
+    owner = "SawfishWM";
+    repo = "sawfish";
+    tag = "sawfish-${finalAttrs.version}";
+    hash = "sha256-4hxws3afDN9RjO9JCEjEgG4/g6bSycrmiJzRoyNnl3s=";
   };
 
   nativeBuildInputs = [
@@ -60,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   strictDeps = true;
+  enableParallelBuilding = true;
 
   postInstall = ''
     for file in $out/lib/sawfish/sawfish-menu \
@@ -73,6 +77,13 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgramArg = [ "--version" ];
+  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
+
   meta = {
     homepage = "http://sawfish.tuxfamily.org/";
     description = "Extensible, Lisp-based window manager";
@@ -86,5 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ ];
     platforms = lib.platforms.unix;
+    mainProgram = "sawfish";
   };
 })
