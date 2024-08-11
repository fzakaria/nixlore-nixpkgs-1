From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_009/100]_gnome-contacts:_46.0_=E2=86=92_47.alpha?=
Date: Sun, 11 Aug 2024 13:54:51 +0000
Message-ID: <333911.patch.caad71f76655@nixpkgs.nixlore.dev>
In-Reply-To: <333911@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911/commits/caad71f766557e7f0353aa892301406d0736b1f8
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-contacts/-/compare/46.0...47.alpha

Tested taking pictures.

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
---
 pkgs/by-name/gn/gnome-contacts/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-contacts/package.nix b/pkgs/by-name/gn/gnome-contacts/package.nix
index 8adb73248323..8d21f75a9921 100644
--- a/pkgs/by-name/gn/gnome-contacts/package.nix
+++ b/pkgs/by-name/gn/gnome-contacts/package.nix
@@ -23,15 +23,17 @@
   ninja,
   libadwaita,
   gsettings-desktop-schemas,
+  gst_all_1,
+  pipewire,
 }:
 
 stdenv.mkDerivation rec {
   pname = "gnome-contacts";
-  version = "46.0";
+  version = "47.alpha";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-contacts/${lib.versions.major version}/gnome-contacts-${version}.tar.xz";
-    hash = "sha256-cK606DWhx3+bzH5XotzCN22TvbYXVxYYJXRF9WxjcN8=";
+    hash = "sha256-SSx/dhbybx+lIQ1SWFzp9xTB2b3n0sNS/PbyHEjYY3w=";
   };
 
   nativeBuildInputs = [
@@ -48,6 +50,10 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-rs # GTK4 sink & paintable
+    pipewire # pipewiresrc
     gtk4
     glib
     libportal-gtk4
