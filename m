From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] planify: build with the -gtk4 variant of evolution-data-server
Date: Fri, 31 May 2024 06:04:45 +0000
Message-ID: <316077.patch.0b8cee8ae495@nixpkgs.nixlore.dev>
In-Reply-To: <316077@nixpkgs.nixlore.dev>
References: <316077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316077/commits/0b8cee8ae4951492f7e010a28c9ff6b1ef942f27
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this saves us from having to build both the webkitgtk_6_0 (gtk4)
AND webkitgtk_4_1 (gtk3) versions of webkitgtk. Planify now depends only
on the webkitgtk_6_0 version
---
 pkgs/applications/office/planify/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/planify/default.nix b/pkgs/applications/office/planify/default.nix
index 6188ffa76741..8702cfb5379a 100644
--- a/pkgs/applications/office/planify/default.nix
+++ b/pkgs/applications/office/planify/default.nix
@@ -7,7 +7,7 @@
 , pkg-config
 , vala
 , wrapGAppsHook4
-, evolution-data-server
+, evolution-data-server-gtk4
 , glib
 , glib-networking
 , gst_all_1
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    evolution-data-server
+    evolution-data-server-gtk4
     glib
     glib-networking
     # Needed for GtkMediaStream creation with success.ogg, see #311295.
