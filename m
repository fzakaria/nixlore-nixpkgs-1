From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] renderdoc: libsForQt5.callPackage -> callPackage
Date: Sat, 28 Sep 2024 02:56:47 +0000
Message-ID: <344995.patch.be3968258812@nixpkgs.nixlore.dev>
In-Reply-To: <344995@nixpkgs.nixlore.dev>
References: <344995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344995/commits/be39682588126e0270546398271f39d0e974ed49
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/renderdoc/default.nix | 41 ++++++++++----------
 pkgs/top-level/all-packages.nix              |  2 +-
 2 files changed, 22 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/tools/renderdoc/default.nix b/pkgs/development/tools/renderdoc/default.nix
index beeeddeb70c5..682fe81dc90c 100644
--- a/pkgs/development/tools/renderdoc/default.nix
+++ b/pkgs/development/tools/renderdoc/default.nix
@@ -1,27 +1,28 @@
 { lib
+, addDriverRunpath
+, autoconf
+, automake
+, bison
+, cmake
 , fetchFromGitHub
+, libglvnd
+, makeWrapper
 , nix-update-script
-, cmake
+, pcre
 , pkg-config
-, mkDerivation
-, qtbase
-, qtx11extras
-, qtsvg
-, makeWrapper
-, vulkan-loader
-, libglvnd
-, xorg
-, python311
 , python311Packages
-, bison
-, pcre
-, automake
-, autoconf
-, addDriverRunpath
-, waylandSupport ? false
+, vulkan-loader
 , wayland
+, xorg
+, qt5
+, stdenv
+# Boolean flags
+, waylandSupport ? true
 }:
+
 let
+  inherit (qt5) qtbase qtsvg qtx11extras wrapQtAppsHook;
+
   custom_swig = fetchFromGitHub {
     owner = "baldurk";
     repo = "swig";
@@ -29,7 +30,7 @@ let
     sha256 = "15r2m5kcs0id64pa2fsw58qll3jyh71jzc04wy20pgsh2326zis6";
   };
 in
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "renderdoc";
   version = "1.34";
 
@@ -41,13 +42,13 @@ mkDerivation rec {
   };
 
   buildInputs = [
-    qtbase qtsvg xorg.libpthreadstubs xorg.libXdmcp qtx11extras vulkan-loader python311
+    qtbase qtsvg xorg.libpthreadstubs xorg.libXdmcp qtx11extras vulkan-loader
   ] ++ (with python311Packages; [
-    pyside2 pyside2-tools shiboken2
+    python pyside2 pyside2-tools shiboken2
   ])
   ++ lib.optional waylandSupport wayland;
 
-  nativeBuildInputs = [ cmake makeWrapper pkg-config bison pcre automake autoconf addDriverRunpath ];
+  nativeBuildInputs = [ cmake makeWrapper pkg-config bison pcre automake autoconf addDriverRunpath wrapQtAppsHook ];
 
   postUnpack = ''
     cp -r ${custom_swig} swig
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d80d39bedd7..bc4da1418b30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11875,7 +11875,7 @@ with pkgs;
 
   renameutils = callPackage ../tools/misc/renameutils { };
 
-  renderdoc = libsForQt5.callPackage ../development/tools/renderdoc { };
+  renderdoc = callPackage ../development/tools/renderdoc { };
 
   repgrep = callPackage ../tools/text/repgrep { };
 
