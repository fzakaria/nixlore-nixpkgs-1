From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] callaudiod: rewrite and adopt by AndersonTorres
Date: Fri, 16 Aug 2024 16:11:22 +0000
Message-ID: <335149.patch.f7eb17e2fed4@nixpkgs.nixlore.dev>
In-Reply-To: <335149@nixpkgs.nixlore.dev>
References: <335149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335149/commits/f7eb17e2fed4e6713bb5b5695a963f2a5b21f4cb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixfmt-rfc-style
- finalAttrs
- split outputs
- get rid of nested with
---
 pkgs/by-name/ca/callaudiod/package.nix | 54 ++++++++++++++++----------
 1 file changed, 34 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ca/callaudiod/package.nix b/pkgs/by-name/ca/callaudiod/package.nix
index f014756ba934..2b23ad06e2f2 100644
--- a/pkgs/by-name/ca/callaudiod/package.nix
+++ b/pkgs/by-name/ca/callaudiod/package.nix
@@ -1,32 +1,39 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, meson
-, ninja
-, pkg-config
-, glib
-, alsa-lib
-, libpulseaudio
+{
+  lib,
+  alsa-lib,
+  fetchFromGitLab,
+  gitUpdater,
+  glib,
+  libpulseaudio,
+  meson,
+  ninja,
+  pkg-config,
+  stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "callaudiod";
   version = "0.1.10";
 
   src = fetchFromGitLab {
     domain = "gitlab.com";
     owner = "mobian1";
-    repo = pname;
-    rev = version;
+    repo = "callaudiod";
+    rev = finalAttrs.version;
     hash = "sha256-gc66XrrFyhF1TvrDECBfGQc+MiDtqZPxdCn0S/43XQU=";
   };
 
-  strictDeps = true;
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
+
   nativeBuildInputs = [
+    glib
     meson
     ninja
     pkg-config
-    glib
   ];
 
   buildInputs = [
@@ -35,11 +42,18 @@ stdenv.mkDerivation rec {
     glib
   ];
 
-  meta = with lib; {
-    description = "Daemon for dealing with audio routing during phone calls";
+  strictDeps = true;
+
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
     homepage = "https://gitlab.com/mobian1/callaudiod";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
+    description = "Daemon for dealing with audio routing during phone calls";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "callaudiocli";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    inherit (alsa-lib.meta) platforms;
   };
-}
+})
