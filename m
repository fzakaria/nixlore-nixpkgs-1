From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rygel: format
Date: Wed, 13 Nov 2024 00:32:33 +0000
Message-ID: <355558.patch.619a42f81a32@nixpkgs.nixlore.dev>
In-Reply-To: <355558@nixpkgs.nixlore.dev>
References: <355558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355558/commits/619a42f81a3252a81ad64248cd2459c676d31e5f
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/rygel/package.nix | 110 ++++++++++++++++--------------
 1 file changed, 58 insertions(+), 52 deletions(-)

diff --git a/pkgs/by-name/ry/rygel/package.nix b/pkgs/by-name/ry/rygel/package.nix
index 4f512d820c63..cc5fb932eaec 100644
--- a/pkgs/by-name/ry/rygel/package.nix
+++ b/pkgs/by-name/ry/rygel/package.nix
@@ -1,32 +1,33 @@
-{ stdenv
-, lib
-, fetchurl
-, docbook-xsl-nons
-, meson
-, ninja
-, pkg-config
-, vala
-, gettext
-, libxml2
-, libxslt
-, gobject-introspection
-, wrapGAppsHook3
-, python3
-, glib
-, gssdp_1_6
-, gupnp_1_6
-, gupnp-av
-, gupnp-dlna
-, gst_all_1
-, libgee
-, libsoup_3
-, gtk3
-, libmediaart
-, sqlite
-, systemd
-, tinysparql
-, shared-mime-info
-, gnome
+{
+  stdenv,
+  lib,
+  fetchurl,
+  docbook-xsl-nons,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  gettext,
+  libxml2,
+  libxslt,
+  gobject-introspection,
+  wrapGAppsHook3,
+  python3,
+  glib,
+  gssdp_1_6,
+  gupnp_1_6,
+  gupnp-av,
+  gupnp-dlna,
+  gst_all_1,
+  libgee,
+  libsoup_3,
+  gtk3,
+  libmediaart,
+  sqlite,
+  systemd,
+  tinysparql,
+  shared-mime-info,
+  gnome,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,7 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.44.1";
 
   # TODO: split out lib
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/rygel/${lib.versions.majorMinor finalAttrs.version}/rygel-${finalAttrs.version}.tar.xz";
@@ -59,28 +63,30 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
-  buildInputs = [
-    glib
-    gssdp_1_6
-    gupnp_1_6
-    gupnp-av
-    gupnp-dlna
-    libgee
-    libsoup_3
-    gtk3
-    libmediaart
-    sqlite
-    systemd
-    tinysparql
-    shared-mime-info
-  ] ++ (with gst_all_1; [
-    gstreamer
-    gst-editing-services
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-bad
-    gst-plugins-ugly
-  ]);
+  buildInputs =
+    [
+      glib
+      gssdp_1_6
+      gupnp_1_6
+      gupnp-av
+      gupnp-dlna
+      libgee
+      libsoup_3
+      gtk3
+      libmediaart
+      sqlite
+      systemd
+      tinysparql
+      shared-mime-info
+    ]
+    ++ (with gst_all_1; [
+      gstreamer
+      gst-editing-services
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-bad
+      gst-plugins-ugly
+    ]);
 
   mesonFlags = [
     "-Dsystemd-user-units-dir=${placeholder "out"}/lib/systemd/user"
