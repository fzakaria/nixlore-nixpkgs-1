From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] clutter-gst: Add missing gstreamer-*
Date: Mon, 23 Dec 2024 15:21:34 +0000
Message-ID: <367668.patch.2f70db3e9429@nixpkgs.nixlore.dev>
In-Reply-To: <367668@nixpkgs.nixlore.dev>
References: <367668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367668/commits/2f70db3e9429746fb2351c6183e6f04b146c04b4
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are explicitly required to build this.
https://gitlab.gnome.org/Archive/clutter-gst/-/blob/master/configure.ac

https://hydra.nixos.org/build/282445316/nixlog/1
---
 pkgs/development/libraries/clutter-gst/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/clutter-gst/default.nix b/pkgs/development/libraries/clutter-gst/default.nix
index 11cdf0b4f7fd..3f67e0ab6fb6 100644
--- a/pkgs/development/libraries/clutter-gst/default.nix
+++ b/pkgs/development/libraries/clutter-gst/default.nix
@@ -11,6 +11,7 @@
   gnome,
   gdk-pixbuf,
   gobject-introspection,
+  gst_all_1,
 }:
 
 stdenv.mkDerivation rec {
@@ -49,6 +50,8 @@ stdenv.mkDerivation rec {
     glib
     cogl
     gdk-pixbuf
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
   ];
 
   postBuild = "rm -rf $out/share/gtk-doc";
