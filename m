From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] gromit-mpx: format
Date: Sat, 21 Sep 2024 16:49:06 +0000
Message-ID: <343538.patch.f1ea39156891@nixpkgs.nixlore.dev>
In-Reply-To: <343538@nixpkgs.nixlore.dev>
References: <343538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343538/commits/f1ea391568911c59f9e52e9b3cd77f3860e6bd96
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/gromit-mpx/default.nix | 45 +++++++++++++++++-----
 1 file changed, 35 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/graphics/gromit-mpx/default.nix b/pkgs/tools/graphics/gromit-mpx/default.nix
index 433c11d95628..d5f7bb3ab7c3 100644
--- a/pkgs/tools/graphics/gromit-mpx/default.nix
+++ b/pkgs/tools/graphics/gromit-mpx/default.nix
@@ -1,7 +1,21 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
-, gtk, glib, pcre, libappindicator, libpthreadstubs, xorg
-, libxkbcommon, libepoxy, at-spi2-core, dbus, libdbusmenu
-, wrapGAppsHook3
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gtk,
+  glib,
+  pcre,
+  libappindicator,
+  libpthreadstubs,
+  xorg,
+  libxkbcommon,
+  libepoxy,
+  at-spi2-core,
+  dbus,
+  libdbusmenu,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation rec {
@@ -15,21 +29,32 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-olDQGw0qDWwXpqRopVoEPDXLRpFiiBo+/jiVeL7R6QA=";
   };
 
-  nativeBuildInputs = [ cmake pkg-config wrapGAppsHook3 ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapGAppsHook3
+  ];
+
   buildInputs = [
-    gtk glib pcre libappindicator libpthreadstubs
-    xorg.libXdmcp libxkbcommon libepoxy at-spi2-core
-    dbus libdbusmenu
+    gtk
+    glib
+    pcre
+    libappindicator
+    libpthreadstubs
+    xorg.libXdmcp
+    libxkbcommon
+    libepoxy
+    at-spi2-core
+    dbus
+    libdbusmenu
   ];
 
   meta = with lib; {
     description = "Desktop annotation tool";
-
     longDescription = ''
       Gromit-MPX (GRaphics Over MIscellaneous Things) is a small tool
       to make annotations on the screen.
     '';
-
     homepage = "https://github.com/bk138/gromit-mpx";
     maintainers = with maintainers; [ pjones ];
     platforms = platforms.linux;
