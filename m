From: "Calum MacRae" <hi@cmacr.ae>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangojuice: fix GTK4 paths
Date: Thu, 19 Dec 2024 15:32:16 +0000
Message-ID: <366578.patch.4c0987d17db1@nixpkgs.nixlore.dev>
In-Reply-To: <366578@nixpkgs.nixlore.dev>
References: <366578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366578/commits/4c0987d17db14967a7b137b3417632f400c913df
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes issues finding GTK4 dependencies, e.g:

GLib-GIO-ERROR **: 15:02:46.139: No GSettings schemas are installed on the system
GLib-GIO-ERROR **: 15:05:00.514: Settings schema 'org.gtk.gtk4.Settings.ColorChooser' is not installed
---
 pkgs/by-name/ma/mangojuice/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mangojuice/package.nix b/pkgs/by-name/ma/mangojuice/package.nix
index 297e733637f4..f60517cea1f4 100644
--- a/pkgs/by-name/ma/mangojuice/package.nix
+++ b/pkgs/by-name/ma/mangojuice/package.nix
@@ -12,6 +12,7 @@
   libadwaita,
   glib,
   libgee,
+  wrapGAppsHook4,
 
   mangohud,
   mesa-demos,
@@ -37,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     vala
     pkg-config
     makeBinaryWrapper
+    wrapGAppsHook4
   ];
 
   buildInputs = [
@@ -47,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   strictDeps = true;
+  dontWrapGApps = true;
 
   postFixup =
     let
@@ -58,7 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     in
     ''
       wrapProgram $out/bin/mangojuice \
-        --prefix PATH : ${path}
+        --prefix PATH : ${path} \
+        "''${gappsWrapperArgs[@]}"
     '';
 
   passthru.updateScript = nix-update-script { };
