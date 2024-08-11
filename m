From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 86/93] gnome.caribou: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:56 +0000
Message-ID: <333917.patch.e186593ede4e@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/e186593ede4eb4900fe81d1365f225ca48ae9825
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/core/caribou/default.nix | 65 ++++++++++++++++----
 1 file changed, 52 insertions(+), 13 deletions(-)

diff --git a/pkgs/desktops/gnome/core/caribou/default.nix b/pkgs/desktops/gnome/core/caribou/default.nix
index ff8af6272799..881e24741d3a 100644
--- a/pkgs/desktops/gnome/core/caribou/default.nix
+++ b/pkgs/desktops/gnome/core/caribou/default.nix
@@ -1,16 +1,37 @@
-{ fetchurl, lib, stdenv, pkg-config, gnome, glib, gtk3, clutter, dbus, python3, libxml2
-, libxklavier, libXtst, gtk2, intltool, libxslt, at-spi2-core, autoreconfHook
-, wrapGAppsHook3, libgee, vala }:
+{
+  fetchurl,
+  lib,
+  stdenv,
+  pkg-config,
+  gnome,
+  glib,
+  gtk3,
+  clutter,
+  dbus,
+  python3,
+  libxml2,
+  libxklavier,
+  libXtst,
+  gtk2,
+  intltool,
+  libxslt,
+  at-spi2-core,
+  autoreconfHook,
+  wrapGAppsHook3,
+  libgee,
+  vala,
+}:
 
 let
   pname = "caribou";
   version = "0.4.21";
-  pythonEnv = python3.withPackages ( ps: with ps; [ pygobject3 ] );
-in stdenv.mkDerivation rec {
-  name = "${pname}-${version}";
+  pythonEnv = python3.withPackages (ps: with ps; [ pygobject3 ]);
+in
+stdenv.mkDerivation rec {
+  name = "caribou-${version}";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${name}.tar.xz";
+    url = "mirror://gnome/sources/caribou/${lib.versions.majorMinor version}/${name}.tar.xz";
     sha256 = "0mfychh1q3dx0b96pjz9a9y112bm9yqyim40yykzxx1hppsdjhww";
   };
 
@@ -38,14 +59,32 @@ in stdenv.mkDerivation rec {
     })
   ];
 
-  nativeBuildInputs = [ pkg-config intltool libxslt libxml2 autoreconfHook wrapGAppsHook3 vala ];
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    libxslt
+    libxml2
+    autoreconfHook
+    wrapGAppsHook3
+    vala
+  ];
 
   buildInputs = [
-    glib gtk3 clutter at-spi2-core dbus pythonEnv python3.pkgs.pygobject3
-    libXtst gtk2
+    glib
+    gtk3
+    clutter
+    at-spi2-core
+    dbus
+    pythonEnv
+    python3.pkgs.pygobject3
+    libXtst
+    gtk2
   ];
 
-  propagatedBuildInputs = [ libgee libxklavier ];
+  propagatedBuildInputs = [
+    libgee
+    libxklavier
+  ];
 
   postPatch = ''
     patchShebangs .
@@ -54,8 +93,8 @@ in stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "gnome.${pname}";
+      packageName = "caribou";
+      attrPath = "gnome.caribou";
     };
   };
 
