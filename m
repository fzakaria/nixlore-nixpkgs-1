From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/5]_gnome-terminal:_3.54.2_=E2=86=92_3.54.3?=
Date: Fri, 24 Jan 2025 01:23:55 +0000
Message-ID: <376278.patch.6a5f13ff8f22@nixpkgs.nixlore.dev>
In-Reply-To: <376278@nixpkgs.nixlore.dev>
References: <376278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376278/commits/6a5f13ff8f22df0054b438051f29c04cad311abf
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-terminal/-/compare/3.54.2...3.54.3
---
 pkgs/by-name/gn/gnome-terminal/package.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-terminal/package.nix b/pkgs/by-name/gn/gnome-terminal/package.nix
index f52e6ad43475..0b876e736971 100644
--- a/pkgs/by-name/gn/gnome-terminal/package.nix
+++ b/pkgs/by-name/gn/gnome-terminal/package.nix
@@ -1,13 +1,13 @@
 {
   stdenv,
   lib,
-  fetchFromGitLab,
+  fetchurl,
   meson,
   ninja,
   pkg-config,
   python3,
   libxml2,
-  gitUpdater,
+  gnome,
   nautilus,
   glib,
   gtk4,
@@ -30,14 +30,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-terminal";
-  version = "3.54.2";
+  version = "3.54.3";
 
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "GNOME";
-    repo = "gnome-terminal";
-    rev = finalAttrs.version;
-    hash = "sha256-81dOdmIwa3OmuUTciTlearqic6bFMfiX1nvoIxJCt/M=";
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-terminal/${lib.versions.majorMinor finalAttrs.version}/gnome-terminal-${finalAttrs.version}.tar.xz";
+    hash = "sha256-Oa8AueYadNjN8oFSvq/uUTwyfhIjoHfRMcR5xQT0pHU=";
   };
 
   nativeBuildInputs = [
@@ -78,8 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gitUpdater {
-      odd-unstable = true;
+    updateScript = gnome.updateScript {
+      packageName = "gnome-terminal";
+      versionPolicy = "odd-unstable";
     };
 
     tests = {
