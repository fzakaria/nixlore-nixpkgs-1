From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/26] xfce.xfce4-docklike-plugin: Backport wayland support
Date: Sat, 02 Nov 2024 03:23:40 +0000
Message-ID: <353048.patch.a31d031e4ca1@nixpkgs.nixlore.dev>
In-Reply-To: <353048@nixpkgs.nixlore.dev>
References: <353048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353048/commits/a31d031e4ca165b031d4872ed98d86aa9e30e365
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By replacing libwnck with libxfce4windowing and using gtk-layer-shell
to position group menu on Wayland.
---
 .../panel-plugins/xfce4-docklike-plugin/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix
index 3f9b414e7713..b4f6121033d0 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-docklike-plugin/default.nix
@@ -3,32 +3,33 @@
 , cairo
 , glib
 , gtk3
+, gtk-layer-shell
 , libX11
 , libxfce4ui
 , libxfce4util
 , xfce4-panel
-, libwnck
+, libxfce4windowing
 }:
 
 mkXfceDerivation {
   category = "panel-plugins";
   pname = "xfce4-docklike-plugin";
-  version = "0.4.2";
-  sha256 = "sha256-M/V8cnEU/nSEDjQ3k8fWiklF5OuNg3uzzJMHBSZBiLU=";
+  version = "0.4.2-unstable-2024-11-04";
+  rev = "1154bf1c9f291d5699663910d5aac71bb3ab2227";
+  sha256 = "sha256-uno3qNyuesK/hJMdAxHZS6XMysr7ySOgJ5ACXGcIWFs=";
 
   buildInputs = [
     cairo
     glib
     gtk3
+    gtk-layer-shell
     libX11
     libxfce4ui
     libxfce4util
     xfce4-panel
-    libwnck
+    libxfce4windowing
   ];
 
-  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
-
   meta = with lib; {
     homepage = "https://docs.xfce.org/panel-plugins/xfce4-docklike-plugin/start";
     description = "Modern, minimalist taskbar for Xfce";
