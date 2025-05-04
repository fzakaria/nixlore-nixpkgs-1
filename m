From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] code-cursor: remove libegl error, restore auto hint
Date: Sun, 04 May 2025 21:27:43 +0000
Message-ID: <404219.patch.76666e1c3165@nixpkgs.nixlore.dev>
In-Reply-To: <404219@nixpkgs.nixlore.dev>
References: <404219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404219/commits/76666e1c316559cbdb0e26807051701fdf9c78b6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/code-cursor/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
index ffbb707574f9..e681cac017f1 100644
--- a/pkgs/by-name/co/code-cursor/package.nix
+++ b/pkgs/by-name/co/code-cursor/package.nix
@@ -7,6 +7,7 @@
   appimageTools,
 
   # linux dependencies
+
   alsa-lib,
   at-spi2-atk,
   autoPatchelfHook,
@@ -15,9 +16,9 @@
   curlWithGnuTls,
   egl-wayland,
   expat,
+  ffmpeg,
   fontconfig,
   freetype,
-  ffmpeg,
   glib,
   glibc,
   glibcLocales,
@@ -26,6 +27,7 @@
   libdrm,
   libgbm,
   libGL,
+  libglvnd,
   libnotify,
   libva-minimal,
   libxkbcommon,
@@ -39,7 +41,6 @@
   vivaldi-ffmpeg-codecs,
   vulkan-loader,
   wayland,
-
   # linux installation
   rsync,
 
@@ -113,6 +114,7 @@ stdenvNoCC.mkDerivation {
     libdrm
     libgbm
     libGL
+    libglvnd
     libva-minimal
     libxkbcommon
     libxkbfile
@@ -162,7 +164,7 @@ stdenvNoCC.mkDerivation {
 
       wrapProgram $out/bin/cursor \
         --add-flags "--update=false" \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=x11 --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update"
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update"
     ''}
 
     ${lib.optionalString hostPlatform.isDarwin ''
