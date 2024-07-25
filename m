From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haguichi: Modernise
Date: Thu, 25 Jul 2024 19:55:29 +0000
Message-ID: <329984.patch.f30c8b032c58@nixpkgs.nixlore.dev>
In-Reply-To: <329984@nixpkgs.nixlore.dev>
References: <329984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329984/commits/f30c8b032c58b7efcb76ec45f178504ec2123f96
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixfmt-rfc-style formatting
- finalAttrs pattern
- no meta-wide with lib
- refs/tags rev
- meta.changelog
- reorder some things
---
 pkgs/tools/networking/haguichi/default.nix | 60 ++++++++++++----------
 1 file changed, 32 insertions(+), 28 deletions(-)

diff --git a/pkgs/tools/networking/haguichi/default.nix b/pkgs/tools/networking/haguichi/default.nix
index 76927c4985e1..d6bb1a1a8769 100644
--- a/pkgs/tools/networking/haguichi/default.nix
+++ b/pkgs/tools/networking/haguichi/default.nix
@@ -1,31 +1,38 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, libadwaita
-, libgee
-, libportal-gtk4
-, meson
-, ninja
-, pkg-config
-, python3
-, vala
-, wrapGAppsHook4
-, desktop-file-utils
-, glib
-, gtk4
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  desktop-file-utils,
+  glib,
+  gtk4,
+  libadwaita,
+  libgee,
+  libportal-gtk4,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  vala,
+  wrapGAppsHook4,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "haguichi";
   version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "ztefn";
     repo = "haguichi";
-    rev = version;
+    rev = "refs/tags/${finalAttrs.version}";
     hash = "sha256-Rhag2P4GAO9qhcajwDHIkgzKZqNii/SgvFwCI6Kc8XE=";
   };
 
+  postPatch = ''
+    patchShebangs meson_post_install.py
+  '';
+
+  strictDeps = true;
+
   nativeBuildInputs = [
     meson
     ninja
@@ -39,25 +46,22 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    glib
+    gtk4
     libadwaita
     libgee
     libportal-gtk4
-    glib
-    gtk4
   ];
 
-  postPatch = ''
-    patchShebangs meson_post_install.py
-  '';
-
   passthru.updateScript = ./update.sh;
 
-  meta = with lib; {
+  meta = {
     description = "Graphical frontend for Hamachi on Linux";
     mainProgram = "haguichi";
     homepage = "https://haguichi.net/";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ OPNA2608 ];
+    changelog = "https://haguichi.net/news/release${lib.strings.replaceStrings ["."] [""] finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
   };
-}
+})
