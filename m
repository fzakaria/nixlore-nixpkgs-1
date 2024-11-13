From: "Matteo Pacini" <m@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bluej: 5.2.0 -> 5.4.1
Date: Wed, 13 Nov 2024 17:14:19 +0000
Message-ID: <355711.patch.77f8650b5585@nixpkgs.nixlore.dev>
In-Reply-To: <355711@nixpkgs.nixlore.dev>
References: <355711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355711/commits/77f8650b5585586748e8df290f29ff84b33484c8
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluej/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bl/bluej/package.nix b/pkgs/by-name/bl/bluej/package.nix
index fa28599ea9da..3189cc40b060 100644
--- a/pkgs/by-name/bl/bluej/package.nix
+++ b/pkgs/by-name/bl/bluej/package.nix
@@ -1,13 +1,12 @@
-{ lib, stdenv, fetchurl, glib, dpkg, wrapGAppsHook3, openjdk17, openjfx17 }:
+{ lib, stdenv, fetchurl, glib, dpkg, wrapGAppsHook3, openjdk21 }:
 let
-  openjdk = openjdk17.override {
+  openjdk = openjdk21.override {
     withJavaFX = true;
-    openjfx_jdk = openjfx17.override { withWebKit = true; };
   };
 in
 stdenv.mkDerivation rec {
   pname = "bluej";
-  version = "5.2.0";
+  version = "5.4.1";
 
   src = fetchurl {
     # We use the deb here. First instinct might be to go for the "generic" JAR
