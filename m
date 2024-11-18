From: "Yongun Seong" <nevivurn@nevi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unison: nixfmt
Date: Mon, 18 Nov 2024 15:21:54 +0000
Message-ID: <356989.patch.bd698aa5080f@nixpkgs.nixlore.dev>
In-Reply-To: <356989@nixpkgs.nixlore.dev>
References: <356989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356989/commits/bd698aa5080f9a3e46bfe937c851a279840d8a81
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f9fdde592d1dcea1b3b6deb16fe92d8c2f36a90a)
---
 pkgs/by-name/un/unison/package.nix | 46 ++++++++++++++++++++----------
 1 file changed, 31 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/un/unison/package.nix b/pkgs/by-name/un/unison/package.nix
index 5ef00224f5c8..75ff3c4e2f51 100644
--- a/pkgs/by-name/un/unison/package.nix
+++ b/pkgs/by-name/un/unison/package.nix
@@ -1,12 +1,13 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, ocamlPackages
-, copyDesktopItems
-, makeDesktopItem
-, wrapGAppsHook3
-, gsettings-desktop-schemas
-, enableX11 ? !stdenv.hostPlatform.isDarwin
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ocamlPackages,
+  copyDesktopItems,
+  makeDesktopItem,
+  wrapGAppsHook3,
+  gsettings-desktop-schemas,
+  enableX11 ? !stdenv.hostPlatform.isDarwin,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,12 +23,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ ocamlPackages.ocaml ocamlPackages.findlib ]
-    ++ lib.optionals enableX11 [ copyDesktopItems wrapGAppsHook3 ];
-  buildInputs = lib.optionals enableX11 [ gsettings-desktop-schemas ocamlPackages.lablgtk3 ];
+  nativeBuildInputs =
+    [
+      ocamlPackages.ocaml
+      ocamlPackages.findlib
+    ]
+    ++ lib.optionals enableX11 [
+      copyDesktopItems
+      wrapGAppsHook3
+    ];
+  buildInputs = lib.optionals enableX11 [
+    gsettings-desktop-schemas
+    ocamlPackages.lablgtk3
+  ];
 
-  makeFlags = [ "PREFIX=$(out)" ]
-    ++ lib.optionals (!ocamlPackages.ocaml.nativeCompilers) [ "NATIVE=false" ];
+  makeFlags = [
+    "PREFIX=$(out)"
+  ] ++ lib.optionals (!ocamlPackages.ocaml.nativeCompilers) [ "NATIVE=false" ];
 
   postInstall = lib.optionalString enableX11 ''
     install -D $src/icons/U.svg $out/share/icons/hicolor/scalable/apps/unison.svg
@@ -42,7 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
     genericName = "File synchronization tool";
     exec = "unison-gui";
     icon = "unison";
-    categories = [ "Utility" "FileTools" "GTK" ];
+    categories = [
+      "Utility"
+      "FileTools"
+      "GTK"
+    ];
     startupNotify = true;
     startupWMClass = "Unison";
   });
