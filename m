From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] clapper: add clappersink to gstreamer plugin path
Date: Sat, 27 Apr 2024 14:25:05 +0000
Message-ID: <307224.patch.f271733dc479@nixpkgs.nixlore.dev>
In-Reply-To: <307224@nixpkgs.nixlore.dev>
References: <307224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307224/commits/f271733dc4798aec3ddac21ed6a883560c900e77
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes
https://github.com/NixOS/nixpkgs/pull/306548#issuecomment-2080680392.
The gstreamer plugin provided in this package is also used by itself.
---
 pkgs/applications/video/clapper/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
index 97285e6e1415..876bb7a20733 100644
--- a/pkgs/applications/video/clapper/default.nix
+++ b/pkgs/applications/video/clapper/default.nix
@@ -65,6 +65,13 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs --build build-aux/meson/postinstall.py
   '';
 
+  # The package uses "clappersink" provided by itself
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : $out/lib/gstreamer-1.0
+    )
+  '';
+
   meta = with lib; {
     description = "A GNOME media player built using GTK4 toolkit and powered by GStreamer with OpenGL rendering";
     longDescription = ''
