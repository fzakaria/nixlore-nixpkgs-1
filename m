From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal: move umockdev to checkInputs
Date: Fri, 02 May 2025 12:17:26 +0000
Message-ID: <403608.patch.ab262e583bb2@nixpkgs.nixlore.dev>
In-Reply-To: <403608@nixpkgs.nixlore.dev>
References: <403608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403608/commits/ab262e583bb2720c210d87054bf8e6ab785dc8eb
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is only required if the tests are enabled.
---
 pkgs/development/libraries/xdg-desktop-portal/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
index 69f97a833a47..7d98544f4cb6 100644
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -92,7 +92,6 @@ stdenv.mkDerivation (finalAttrs: {
       pipewire
       gst_all_1.gst-plugins-base
       libgudev
-      umockdev
 
       # For icon validator
       gdk-pixbuf
@@ -125,6 +124,8 @@ stdenv.mkDerivation (finalAttrs: {
     umockdev
   ];
 
+  checkInputs = [ umockdev ];
+
   mesonFlags =
     [
       "--sysconfdir=/etc"
