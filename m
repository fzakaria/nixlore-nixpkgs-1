From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] adwaita-fonts: Remove unused dependencies
Date: Mon, 03 Mar 2025 14:17:38 +0000
Message-ID: <386737.patch.8674efe537f5@nixpkgs.nixlore.dev>
In-Reply-To: <386737@nixpkgs.nixlore.dev>
References: <386737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386737/commits/8674efe537f5907a9b5488aa8a676f54f438b11b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream meson.build only contains a single install_data() and
gnome-common is dead.
---
 pkgs/by-name/ad/adwaita-fonts/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ad/adwaita-fonts/package.nix b/pkgs/by-name/ad/adwaita-fonts/package.nix
index 9eb7280d2c0b..52f79327a0ab 100644
--- a/pkgs/by-name/ad/adwaita-fonts/package.nix
+++ b/pkgs/by-name/ad/adwaita-fonts/package.nix
@@ -1,15 +1,12 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitLab,
-  pkg-config,
   meson,
   ninja,
-  glib,
-  gnome-common,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "adwaita-fonts";
   version = "48.2";
 
@@ -22,21 +19,15 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    pkg-config
     meson
     ninja
   ];
 
-  buildInputs = [
-    glib
-    gnome-common
-  ];
-
   meta = {
     description = "Adwaita Sans, a variation of Inter, and Adwaita Mono, Iosevka customized to match Inter";
     homepage = "https://gitlab.gnome.org/GNOME/adwaita-fonts";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.qxrein ];
+    maintainers = [ lib.maintainers.qxrein ] ++ lib.teams.gnome.members;
   };
 })
