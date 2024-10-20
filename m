From: "PapayaJackal" <145766029+PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coyim: nixfmt
Date: Sun, 20 Oct 2024 12:36:15 +0000
Message-ID: <350013.patch.877334ef365a@nixpkgs.nixlore.dev>
In-Reply-To: <350013@nixpkgs.nixlore.dev>
References: <350013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350013/commits/877334ef365a950747056e0c520e26b66be3bb79
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coyim/package.nix | 41 ++++++++++++++++++++-----------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/co/coyim/package.nix b/pkgs/by-name/co/coyim/package.nix
index 06eac7b7786d..60da34d0f2ac 100644
--- a/pkgs/by-name/co/coyim/package.nix
+++ b/pkgs/by-name/co/coyim/package.nix
@@ -1,14 +1,15 @@
-{ lib
-, stdenv
-, buildGoModule
-, fetchFromGitHub
-, pkg-config
-, cairo
-, gdk-pixbuf
-, glib
-, adwaita-icon-theme
-, wrapGAppsHook3
-, gtk3
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  cairo,
+  gdk-pixbuf,
+  glib,
+  adwaita-icon-theme,
+  wrapGAppsHook3,
+  gtk3,
 }:
 
 buildGoModule {
@@ -24,16 +25,28 @@ buildGoModule {
 
   vendorHash = "sha256-zG7r/Db6XiwKoHRduGj3tEh/KT1hsuBoSGLYaZ+qO0Y=";
 
-  nativeBuildInputs = [ pkg-config wrapGAppsHook3 ];
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+  ];
 
-  buildInputs = [ glib cairo gdk-pixbuf gtk3 adwaita-icon-theme ];
+  buildInputs = [
+    glib
+    cairo
+    gdk-pixbuf
+    gtk3
+    adwaita-icon-theme
+  ];
 
   meta = {
     description = "Safe and secure chat client";
     mainProgram = "coyim";
     homepage = "https://coy.im/";
     license = lib.licenses.gpl3;
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
     broken = stdenv.hostPlatform.isDarwin;
     maintainers = with lib.maintainers; [ PapayaJackal ];
   };
