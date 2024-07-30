From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.thunar: Enable various optional features
Date: Tue, 30 Jul 2024 15:17:38 +0000
Message-ID: <331102.patch.382426770fdd@nixpkgs.nixlore.dev>
In-Reply-To: <331102@nixpkgs.nixlore.dev>
References: <331102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331102/commits/382426770fdd37d47ed8441b67b7c850bc0559ae
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By grepping "not found" in https://hydra.nixos.org/build/267254069/nixlog/1.

Fixes https://github.com/NixOS/nixpkgs/issues/330911.
---
 pkgs/desktops/xfce/core/thunar/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/core/thunar/default.nix b/pkgs/desktops/xfce/core/thunar/default.nix
index fe3b23323c63..91e2ddb01c8a 100644
--- a/pkgs/desktops/xfce/core/thunar/default.nix
+++ b/pkgs/desktops/xfce/core/thunar/default.nix
@@ -4,13 +4,15 @@
 , exo
 , gdk-pixbuf
 , gtk3
+, libexif
 , libgudev
 , libnotify
 , libX11
 , libxfce4ui
 , libxfce4util
 , libxslt
-, pcre
+, pcre2
+, xfce4-panel
 , xfconf
 , gobject-introspection
 , makeWrapper
@@ -36,11 +38,13 @@ let unwrapped = mkXfceDerivation {
     gdk-pixbuf
     gtk3
     libX11
+    libexif # image properties page
     libgudev
     libnotify
     libxfce4ui
     libxfce4util
-    pcre
+    pcre2 # search & replace renamer
+    xfce4-panel # trash panel applet plugin
     xfconf
   ];
 
