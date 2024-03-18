From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gphoto2: Format files using nixfmt-rfc-style
Date: Mon, 18 Mar 2024 07:06:41 +0000
Message-ID: <296832.patch.2f32591c87fe@nixpkgs.nixlore.dev>
In-Reply-To: <296832@nixpkgs.nixlore.dev>
References: <296832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296832/commits/2f32591c87feed6ddb30271e02851c3485f72989
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gphoto2.nix     |  9 +++++--
 pkgs/by-name/li/libgphoto2/package.nix | 36 ++++++++++++--------------
 2 files changed, 24 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/programs/gphoto2.nix b/nixos/modules/programs/gphoto2.nix
index d9f09483f63c..1099241a5486 100644
--- a/nixos/modules/programs/gphoto2.nix
+++ b/nixos/modules/programs/gphoto2.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 {
   meta.maintainers = [ lib.maintainers.league ];
@@ -23,6 +28,6 @@
   config = lib.mkIf config.programs.gphoto2.enable {
     services.udev.packages = [ pkgs.libgphoto2 ];
     environment.systemPackages = [ pkgs.gphoto2 ];
-    users.groups.camera = {};
+    users.groups.camera = { };
   };
 }
diff --git a/pkgs/by-name/li/libgphoto2/package.nix b/pkgs/by-name/li/libgphoto2/package.nix
index 31f4130d663d..e3101400b22c 100644
--- a/pkgs/by-name/li/libgphoto2/package.nix
+++ b/pkgs/by-name/li/libgphoto2/package.nix
@@ -1,18 +1,19 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, buildPackages
-, autoreconfHook
-, pkg-config
-, gettext
-, libusb1
-, libtool
-, libexif
-, libgphoto2
-, libjpeg
-, curl
-, libxml2
-, gd
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildPackages,
+  autoreconfHook,
+  pkg-config,
+  gettext,
+  libusb1,
+  libtool,
+  libexif,
+  libgphoto2,
+  libjpeg,
+  curl,
+  libxml2,
+  gd,
 }:
 
 stdenv.mkDerivation rec {
@@ -56,10 +57,7 @@ stdenv.mkDerivation rec {
   postInstall =
     let
       executablePrefix =
-        if stdenv.buildPlatform == stdenv.hostPlatform then
-          "$out"
-        else
-          buildPackages.libgphoto2;
+        if stdenv.buildPlatform == stdenv.hostPlatform then "$out" else buildPackages.libgphoto2;
     in
     ''
       mkdir -p $out/lib/udev/{rules.d,hwdb.d}
