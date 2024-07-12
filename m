From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ffado: actually get rid of Qt dependency for real this time
Date: Fri, 12 Jul 2024 11:55:28 +0000
Message-ID: <326539.patch.b99be9ccc7ba@nixpkgs.nixlore.dev>
In-Reply-To: <326539@nixpkgs.nixlore.dev>
References: <326539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326539/commits/b99be9ccc7ba4eba576bb3b4443e19a590fb5078
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ffado/default.nix | 8 +++-----
 pkgs/top-level/all-packages.nix          | 4 ++--
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
index 207e0a6fe30d..cf9c87ed625c 100644
--- a/pkgs/os-specific/linux/ffado/default.nix
+++ b/pkgs/os-specific/linux/ffado/default.nix
@@ -1,11 +1,9 @@
 {
   lib,
   stdenv,
-  mkDerivation,
   argp-standalone,
   dbus,
   dbus_cplusplus,
-  desktop-file-utils,
   fetchurl,
   glibmm,
   libavc1394,
@@ -18,7 +16,7 @@
   scons,
   which,
   withMixer ? false,
-  wrapQtAppsHook,
+  qt5,
 }:
 
 let
@@ -33,7 +31,7 @@ let
     else
       python311;
 in
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "ffado";
   version = "2.4.9";
 
@@ -65,7 +63,7 @@ mkDerivation rec {
     ++ lib.optionals withMixer [
       python
       python.pkgs.pyqt5
-      wrapQtAppsHook
+      qt5.wrapQtAppsHook
     ];
 
   prefixKey = "PREFIX=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c666ddd2b154..cf92aa3da70c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26753,8 +26753,8 @@ with pkgs;
 
   fatrace = callPackage ../os-specific/linux/fatrace { };
 
-  ffado = libsForQt5.callPackage ../os-specific/linux/ffado { };
-  ffado-mixer = libsForQt5.callPackage ../os-specific/linux/ffado { withMixer = true; };
+  ffado = callPackage ../os-specific/linux/ffado { };
+  ffado-mixer = callPackage ../os-specific/linux/ffado { withMixer = true; };
   libffado = ffado;
 
   fbterm = callPackage ../os-specific/linux/fbterm { };
