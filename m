From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaybg: add webp support
Date: Sun, 13 Jul 2025 01:14:26 +0000
Message-ID: <424711.patch.d5953612a459@nixpkgs.nixlore.dev>
In-Reply-To: <424711@nixpkgs.nixlore.dev>
References: <424711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424711/commits/d5953612a45974dd7a0c1b3fb5f3b83f03ad913d
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaybg/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/sw/swaybg/package.nix b/pkgs/by-name/sw/swaybg/package.nix
index 3f24ffb75864..48af7410eb36 100644
--- a/pkgs/by-name/sw/swaybg/package.nix
+++ b/pkgs/by-name/sw/swaybg/package.nix
@@ -10,6 +10,8 @@
   wayland-protocols,
   cairo,
   gdk-pixbuf,
+  gnome,
+  webp-pixbuf-loader,
   wayland-scanner,
   wrapGAppsNoGuiHook,
   librsvg,
@@ -50,6 +52,18 @@ stdenv.mkDerivation rec {
     "-Dman-pages=enabled"
   ];
 
+  # add support for webp
+  postInstall = ''
+    export GDK_PIXBUF_MODULE_FILE="${
+      gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+        extraLoaders = [
+          librsvg
+          webp-pixbuf-loader
+        ];
+      }
+    }"
+  '';
+
   meta = with lib; {
     description = "Wallpaper tool for Wayland compositors";
     inherit (src.meta) homepage;
