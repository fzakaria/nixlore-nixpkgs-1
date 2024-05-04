From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] apostrophe: format with nixfmt-rfc-style
Date: Sat, 04 May 2024 12:39:37 +0000
Message-ID: <309031.patch.83ceecf14899@nixpkgs.nixlore.dev>
In-Reply-To: <309031@nixpkgs.nixlore.dev>
References: <309031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309031/commits/83ceecf14899dabfd2c84ba95cbd25cfe2120c62
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apostrophe/package.nix | 80 ++++++++++++++++++++------
 1 file changed, 61 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ap/apostrophe/package.nix b/pkgs/by-name/ap/apostrophe/package.nix
index b3915a9651fb..c335268df8a6 100644
--- a/pkgs/by-name/ap/apostrophe/package.nix
+++ b/pkgs/by-name/ap/apostrophe/package.nix
@@ -1,34 +1,76 @@
-{ lib, stdenv, fetchFromGitLab, meson, ninja
-, wrapGAppsHook3, pkg-config, desktop-file-utils
-, appstream-glib, python3Packages, glib, gobject-introspection
-, gtk3, webkitgtk, glib-networking, gnome, gspell, texliveMedium
-, shared-mime-info, libhandy, fira, sassc
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  wrapGAppsHook3,
+  pkg-config,
+  desktop-file-utils,
+  appstream-glib,
+  python3Packages,
+  glib,
+  gobject-introspection,
+  gtk3,
+  webkitgtk,
+  glib-networking,
+  gnome,
+  gspell,
+  texliveMedium,
+  shared-mime-info,
+  libhandy,
+  fira,
+  sassc,
 }:
 
 let
-  pythonEnv = python3Packages.python.withPackages(p: with p; [
-    regex setuptools levenshtein pyenchant
-    pygobject3 pycairo pypandoc chardet
-  ]);
-
-in stdenv.mkDerivation rec {
+  pythonEnv = python3Packages.python.withPackages (
+    p: with p; [
+      regex
+      setuptools
+      levenshtein
+      pyenchant
+      pygobject3
+      pycairo
+      pypandoc
+      chardet
+    ]
+  );
+in
+stdenv.mkDerivation rec {
   pname = "apostrophe";
   version = "2.6.3";
 
   src = fetchFromGitLab {
-    owner  = "World";
-    repo   = pname;
+    owner = "World";
+    repo = pname;
     domain = "gitlab.gnome.org";
-    rev    = "v${version}";
+    rev = "v${version}";
     sha256 = "sha256-RBrrG1TO810LidIelYGNaK7PjDq84D0cA8VcMojAW3M=";
   };
 
-  nativeBuildInputs = [ meson ninja pkg-config desktop-file-utils
-    appstream-glib wrapGAppsHook3 sassc gobject-introspection ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    desktop-file-utils
+    appstream-glib
+    wrapGAppsHook3
+    sassc
+    gobject-introspection
+  ];
 
-  buildInputs = [ glib pythonEnv gtk3
-    gnome.adwaita-icon-theme webkitgtk gspell texliveMedium
-    glib-networking libhandy ];
+  buildInputs = [
+    glib
+    pythonEnv
+    gtk3
+    gnome.adwaita-icon-theme
+    webkitgtk
+    gspell
+    texliveMedium
+    glib-networking
+    libhandy
+  ];
 
   postPatch = ''
     substituteInPlace data/media/css/web/base.css                                        \
