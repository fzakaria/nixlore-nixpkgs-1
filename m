From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immersed: nixfmt
Date: Fri, 08 Nov 2024 22:29:08 +0000
Message-ID: <354619.patch.d777c8158f2f@nixpkgs.nixlore.dev>
In-Reply-To: <354619@nixpkgs.nixlore.dev>
References: <354619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354619/commits/d777c8158f2f96706078b0e5888c956a4f21f613
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immersed/darwin.nix  | 20 ++++++++----
 pkgs/by-name/im/immersed/linux.nix   | 48 +++++++++++++++-------------
 pkgs/by-name/im/immersed/package.nix | 38 ++++++++++++++++------
 3 files changed, 67 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/im/immersed/darwin.nix b/pkgs/by-name/im/immersed/darwin.nix
index c43d92ccfda1..e156cc493c8e 100644
--- a/pkgs/by-name/im/immersed/darwin.nix
+++ b/pkgs/by-name/im/immersed/darwin.nix
@@ -1,13 +1,19 @@
-{ stdenv
-, pname
-, version
-, src
-, meta
-, undmg
+{
+  stdenv,
+  pname,
+  version,
+  src,
+  meta,
+  undmg,
 }:
 
 stdenv.mkDerivation {
-  inherit pname version src meta;
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
 
   nativeBuildInputs = [ undmg ];
 
diff --git a/pkgs/by-name/im/immersed/linux.nix b/pkgs/by-name/im/immersed/linux.nix
index fb989ef291c3..0447090c8231 100644
--- a/pkgs/by-name/im/immersed/linux.nix
+++ b/pkgs/by-name/im/immersed/linux.nix
@@ -1,9 +1,10 @@
-{ pname
-, version
-, src
-, meta
-, appimageTools
-, libgpg-error
+{
+  pname,
+  version,
+  src,
+  meta,
+  appimageTools,
+  libgpg-error,
 }:
 
 let
@@ -22,23 +23,24 @@ appimageTools.wrapAppImage rec {
   inherit pname version meta;
   src = src';
 
-  extraPkgs = pkgs: with pkgs; [
-    libgpg-error
-    fontconfig
-    libGL
-    mesa
-    wayland
-    pipewire
-    fribidi
-    harfbuzz
-    freetype
-    libthai
-    e2fsprogs
-    zlib
-    libp11
-    xorg.libX11
-    xorg.libSM
-  ];
+  extraPkgs =
+    pkgs: with pkgs; [
+      libgpg-error
+      fontconfig
+      libGL
+      mesa
+      wayland
+      pipewire
+      fribidi
+      harfbuzz
+      freetype
+      libthai
+      e2fsprogs
+      zlib
+      libp11
+      xorg.libX11
+      xorg.libSM
+    ];
 
   multiArch = true;
 }
diff --git a/pkgs/by-name/im/immersed/package.nix b/pkgs/by-name/im/immersed/package.nix
index ece3cb1dbce3..6073d60fc309 100644
--- a/pkgs/by-name/im/immersed/package.nix
+++ b/pkgs/by-name/im/immersed/package.nix
@@ -1,8 +1,9 @@
-{ lib
-, appimageTools
-, callPackage
-, fetchurl
-, stdenv
+{
+  lib,
+  appimageTools,
+  callPackage,
+  fetchurl,
+  stdenv,
 }:
 let
   pname = "immersed";
@@ -26,11 +27,30 @@ let
     description = "VR coworking platform";
     homepage = "https://immersed.com";
     license = licenses.unfree;
-    maintainers = with maintainers; [ haruki7049 pandapip1 ];
+    maintainers = with maintainers; [
+      haruki7049
+      pandapip1
+    ];
     platforms = builtins.attrNames sources;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
 
-in if stdenv.hostPlatform.isDarwin
-then callPackage ./darwin.nix { inherit pname version src meta; }
-else callPackage ./linux.nix { inherit pname version src meta; }
+in
+if stdenv.hostPlatform.isDarwin then
+  callPackage ./darwin.nix {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+  }
+else
+  callPackage ./linux.nix {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+  }
