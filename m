From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] emojipick: finalAttrs, nixfmt-rfc-style, and hammer
Date: Mon, 07 Oct 2024 15:17:07 +0000
Message-ID: <347110.patch.da3dd0cede4f@nixpkgs.nixlore.dev>
In-Reply-To: <347110@nixpkgs.nixlore.dev>
References: <347110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347110/commits/da3dd0cede4f32857221c4afc868af78d2004e70
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/emojipick/default.nix | 73 ++++++++++----------
 1 file changed, 38 insertions(+), 35 deletions(-)

diff --git a/pkgs/applications/misc/emojipick/default.nix b/pkgs/applications/misc/emojipick/default.nix
index 9a5f68cfd455..4b9570c6ea6b 100644
--- a/pkgs/applications/misc/emojipick/default.nix
+++ b/pkgs/applications/misc/emojipick/default.nix
@@ -1,36 +1,52 @@
-{ stdenvNoCC
-, fetchFromGitHub
-, lib
-, python3
-, xclip
-, libnotify
-, dmenu
-, rofi
-, installShellFiles
-# Boolean flags
-, emojipick-use-rofi ? false
-, emojipick-copy-to-clipboard ? true
-, emojipick-show-notifications ? true
-, emojipick-print-emoji ? true
-, emojipick-font-family ? "Noto Color Emoji"
-, emojipick-font-size ? "18"
+{
+  lib,
+  dmenu,
+  fetchFromGitHub,
+  installShellFiles,
+  libnotify,
+  python3,
+  rofi,
+  stdenvNoCC,
+  xclip,
+  # Boolean flags
+  emojipick-copy-to-clipboard ? true,
+  emojipick-print-emoji ? true,
+  emojipick-show-notifications ? true,
+  emojipick-use-rofi ? false,
+  # Configurable options
+  emojipick-font-family ? "Noto Color Emoji",
+  emojipick-font-size ? "18",
+
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "emojipick";
-  version = "2021-01-27";
+  version = "20210127";
 
   src = fetchFromGitHub {
     owner = "thingsiplay";
     repo = "emojipick";
-    rev = "20210127";
-    sha256 = "1kib3cyx6z9v9qw6yrfx5sklanpk5jbxjc317wi7i7ljrg0vdazp";
+    rev = finalAttrs.version;
+    hash = "sha256-96u2wcuSnngiP2Ew2Zcs81pFpy7dZW84Tjt90z0bK84=";
   };
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  buildInputs = [
+    libnotify
+    python3
+    xclip
+    (if emojipick-use-rofi then rofi else dmenu)
+  ];
+
   dontConfigure = true;
+
   dontBuild = true;
 
-  # Patch configuration
+  strictDeps = true;
+
   # notify-send has to be patched in a bash file
   postPatch = ''
     substituteInPlace emojipick \
@@ -44,19 +60,6 @@ stdenvNoCC.mkDerivation {
       --replace notify-send ${libnotify}/bin/notify-send
   '';
 
-  nativeBuildInputs = [
-    installShellFiles
-  ];
-
-  buildInputs = [
-    python3
-    xclip
-    libnotify
-    (if emojipick-use-rofi then rofi else dmenu)
-  ];
-
-  strictDeps = true;
-
   installPhase = ''
     runHook preInstall
 
@@ -73,4 +76,4 @@ stdenvNoCC.mkDerivation {
     maintainers = with lib.maintainers; [ alexnortung ];
     platforms = lib.platforms.linux;
   };
-}
+})
