From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] psst: add darwin support
Date: Thu, 28 Nov 2024 09:32:24 +0000
Message-ID: <359804.patch.4bea3bbaed95@nixpkgs.nixlore.dev>
In-Reply-To: <359804@nixpkgs.nixlore.dev>
References: <359804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359804/commits/4bea3bbaed95a238f16666fd35277993c58717a6
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psst/package.nix | 54 ++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ps/psst/package.nix b/pkgs/by-name/ps/psst/package.nix
index 92be2b35c162..ebc533b9bbe7 100644
--- a/pkgs/by-name/ps/psst/package.nix
+++ b/pkgs/by-name/ps/psst/package.nix
@@ -8,30 +8,30 @@
   glib,
   gtk3,
   lib,
+  libclang,
   makeDesktopItem,
   nix-update-script,
   pango,
   pkg-config,
   rustPlatform,
+  stdenv,
 }:
 
 let
   desktopItem = makeDesktopItem {
-    name = "Psst";
-    exec = "psst-gui";
-    comment = "Fast and multi-platform Spotify client with native GUI";
-    desktopName = "Psst";
-    type = "Application";
     categories = [
       "Audio"
       "AudioVideo"
     ];
+    comment = "Spotify client with native GUI written in Rust, without Electron";
+    desktopName = "Psst";
+    exec = "psst-gui %U";
     icon = "psst";
-    terminal = false;
+    name = "Psst";
     startupWMClass = "psst-gui";
   };
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "psst";
   version = "0-unstable-2025-02-22";
 
@@ -48,18 +48,25 @@ rustPlatform.buildRustPackage rec {
   # specify the subdirectory of the binary crate to build from the workspace
   buildAndTestSubdir = "psst-gui";
 
+  env = {
+    LIBCLANG_PATH = "${lib.getLib libclang}/lib";
+  };
+
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [
-    alsa-lib
-    atk
-    cairo
-    dbus
-    gdk-pixbuf
-    glib
-    gtk3
-    pango
-  ];
+  buildInputs =
+    [
+      atk
+      cairo
+      gdk-pixbuf
+      glib
+      gtk3
+      pango
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      dbus
+    ];
 
   patches = [
     # Use a fixed build time, hard-code upstream URL instead of trying to read `.git`
@@ -67,17 +74,18 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
-    install -Dm444 psst-gui/assets/logo_512.png $out/share/icons/hicolor/512x512/apps/${pname}.png
-    install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*
+    install -Dm644 psst-gui/assets/logo_512.png -t $out/share/icons/hicolor/512x512/apps/psst.png
+    install -Dm644 ${desktopItem}/share/applications/* -t $out/share/applications
   '';
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
-  meta = with lib; {
-    description = "Fast and multi-platform Spotify client with native GUI";
+  meta = {
+    description = "Spotify client with native GUI written in Rust, without Electron";
     homepage = "https://github.com/jpochyla/psst";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
       vbrandl
       peterhoeg
     ];
