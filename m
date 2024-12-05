From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordbook: unstable-2022-11-02 -> 0.4.0
Date: Thu, 05 Dec 2024 11:32:27 +0000
Message-ID: <362050.patch.5e2691906fb5@nixpkgs.nixlore.dev>
In-Reply-To: <362050@nixpkgs.nixlore.dev>
References: <362050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362050/commits/5e2691906fb5f2464766e39bd7ee36ee8dddc8f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11e3270b19fbbec68096f671c4e442f54d4494f4)
---
 pkgs/by-name/wo/wordbook/package.nix | 49 +++++++++++++---------------
 1 file changed, 22 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/wo/wordbook/package.nix b/pkgs/by-name/wo/wordbook/package.nix
index 314ae208f9d5..870a3d762986 100644
--- a/pkgs/by-name/wo/wordbook/package.nix
+++ b/pkgs/by-name/wo/wordbook/package.nix
@@ -1,30 +1,28 @@
-{ lib
-, fetchFromGitHub
-, python3
-, meson
-, ninja
-, pkg-config
-, glib
-, gtk4
-, libadwaita
-, librsvg
-, espeak-ng
-, gobject-introspection
-, wrapGAppsHook4
-, appstream-glib
-, desktop-file-utils
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  meson,
+  ninja,
+  pkg-config,
+  libadwaita,
+  espeak-ng,
+  gobject-introspection,
+  wrapGAppsHook4,
+  appstream-glib,
+  desktop-file-utils,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "wordbook";
-  version = "unstable-2022-11-02";
-  format = "other";
+  version = "0.4.0";
+  pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "fushinari";
     repo = "Wordbook";
-    rev = "2d79e9e9ef21ba4b54d0b46c764a1481a06f0f1b";
-    hash = "sha256-ktusZEQ7m8P0kiH09r3XC6q9bQCWVCn543IMLKmULDo=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-oiAXSDJJtlV6EIHzi+jFv+Ym1XHCMLx9DN1YRiXZNzc=";
   };
 
   nativeBuildInputs = [
@@ -38,13 +36,10 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   buildInputs = [
-    glib
-    gtk4
-    librsvg
     libadwaita
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     pygobject3
     wn
   ];
@@ -59,12 +54,12 @@ python3.pkgs.buildPythonApplication rec {
     )
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Offline English-English dictionary application built for GNOME";
     mainProgram = "wordbook";
     homepage = "https://github.com/fushinari/Wordbook";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ zendo ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ zendo ];
   };
 }
