From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kew: nix-rfc-format
Date: Sat, 01 Mar 2025 22:59:32 +0000
Message-ID: <386250.patch.0c2bb58465bf@nixpkgs.nixlore.dev>
In-Reply-To: <386250@nixpkgs.nixlore.dev>
References: <386250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386250/commits/0c2bb58465bf3a82d8046733d7d4c9eeea10cab8
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kew/package.nix | 50 +++++++++++++++++++++------------
 1 file changed, 32 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ke/kew/package.nix b/pkgs/by-name/ke/kew/package.nix
index d04a301055bf..29f55beafa94 100644
--- a/pkgs/by-name/ke/kew/package.nix
+++ b/pkgs/by-name/ke/kew/package.nix
@@ -1,21 +1,22 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fftwFloat
-, chafa
-, glib
-, libopus
-, opusfile
-, libvorbis
-, taglib
-, faad2
-, libogg
-, pkg-config
-, versionCheckHook
-, gitUpdater
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fftwFloat,
+  chafa,
+  glib,
+  libopus,
+  opusfile,
+  libvorbis,
+  taglib,
+  faad2,
+  libogg,
+  pkg-config,
+  versionCheckHook,
+  gitUpdater,
 }:
 
-stdenv.mkDerivation(finalAttrs: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "kew";
   version = "3.0.3";
 
@@ -27,7 +28,17 @@ stdenv.mkDerivation(finalAttrs: {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ fftwFloat.dev chafa glib.dev libopus opusfile libvorbis taglib faad2 libogg ];
+  buildInputs = [
+    fftwFloat.dev
+    chafa
+    glib.dev
+    libopus
+    opusfile
+    libvorbis
+    taglib
+    faad2
+    libogg
+  ];
 
   installFlags = [
     "MAN_DIR=${placeholder "out"}/share/man"
@@ -48,7 +59,10 @@ stdenv.mkDerivation(finalAttrs: {
     homepage = "https://github.com/ravachol/kew";
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ demine matteopacini ];
+    maintainers = with lib.maintainers; [
+      demine
+      matteopacini
+    ];
     mainProgram = "kew";
   };
 })
