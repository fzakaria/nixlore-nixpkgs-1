From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/93] gnome.vinagre: Format with nixfmt
Date: Sun, 11 Aug 2024 14:13:58 +0000
Message-ID: <333917.patch.1da4f864b63e@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/1da4f864b63e4dd20f1355453a87687356c0cb08
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/apps/vinagre/default.nix | 38 +++++++++++++++++---
 1 file changed, 33 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/vinagre/default.nix b/pkgs/desktops/gnome/apps/vinagre/default.nix
index 636426ac2f37..e1dbf0a71882 100644
--- a/pkgs/desktops/gnome/apps/vinagre/default.nix
+++ b/pkgs/desktops/gnome/apps/vinagre/default.nix
@@ -1,12 +1,28 @@
-{ lib, stdenv, fetchurl, fetchpatch, pkg-config, gtk3, gnome, adwaita-icon-theme, vte, libxml2, gtk-vnc, intltool
-, libsecret, itstool, wrapGAppsHook3, librsvg }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  pkg-config,
+  gtk3,
+  gnome,
+  adwaita-icon-theme,
+  vte,
+  libxml2,
+  gtk-vnc,
+  intltool,
+  libsecret,
+  itstool,
+  wrapGAppsHook3,
+  librsvg,
+}:
 
 stdenv.mkDerivation rec {
   pname = "vinagre";
   version = "3.22.0";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/vinagre/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/vinagre/${lib.versions.majorMinor version}/vinagre-${version}.tar.xz";
     sha256 = "cd1cdbacca25c8d1debf847455155ee798c3e67a20903df8b228d4ece5505e82";
   };
 
@@ -20,9 +36,21 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  nativeBuildInputs = [ pkg-config intltool itstool wrapGAppsHook3 ];
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    itstool
+    wrapGAppsHook3
+  ];
+
   buildInputs = [
-    gtk3 vte libxml2 gtk-vnc libsecret adwaita-icon-theme librsvg
+    gtk3
+    vte
+    libxml2
+    gtk-vnc
+    libsecret
+    adwaita-icon-theme
+    librsvg
   ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-format-nonliteral";
