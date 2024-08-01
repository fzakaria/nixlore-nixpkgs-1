From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] google-chrome: sort lists of dependencies somewhat alphabetically
Date: Thu, 01 Aug 2024 08:50:58 +0000
Message-ID: <331482.patch.8af96e85b6be@nixpkgs.nixlore.dev>
In-Reply-To: <331482@nixpkgs.nixlore.dev>
References: <331482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331482/commits/8af96e85b6beec8465d1ded84bd9479113ab8fa7
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fb0dede5f67da9d153221f30a09078a2a07ddb4c)
---
 pkgs/by-name/go/google-chrome/package.nix | 161 +++++++++++-----------
 1 file changed, 80 insertions(+), 81 deletions(-)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 94f3546f0b23..452d9ac8dc7c 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -1,48 +1,48 @@
 {
+  fetchurl,
   lib,
-  stdenv,
-  patchelf,
   makeWrapper,
-  fetchurl,
+  patchelf,
+  stdenv,
   writeScript,
 
   # Linked dynamic libraries.
-  glib,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  expat,
   fontconfig,
   freetype,
-  pango,
-  cairo,
+  gcc-unwrapped,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  gtk4,
+  libdrm,
+  libglvnd,
+  libkrb5,
   libX11,
-  libXi,
-  atk,
-  nss,
-  nspr,
+  libxcb,
+  libXcomposite,
   libXcursor,
+  libXdamage,
   libXext,
   libXfixes,
+  libXi,
+  libxkbcommon,
+  libXrandr,
   libXrender,
   libXScrnSaver,
-  libXcomposite,
-  libxcb,
-  alsa-lib,
-  libXdamage,
-  libXtst,
-  libXrandr,
   libxshmfence,
-  expat,
-  cups,
-  dbus,
-  gtk3,
-  gtk4,
-  gdk-pixbuf,
-  gcc-unwrapped,
-  at-spi2-atk,
-  at-spi2-core,
-  libkrb5,
-  libdrm,
-  libglvnd,
+  libXtst,
   mesa,
-  libxkbcommon,
+  nspr,
+  nss,
+  pango,
   pipewire,
   wayland, # ozone/wayland
 
@@ -61,17 +61,17 @@
 
   # Additional dependencies according to other distros.
   ## Ubuntu
-  liberation_ttf,
   curl,
+  liberation_ttf,
   util-linux,
-  xdg-utils,
   wget,
+  xdg-utils,
   ## Arch Linux.
   flac,
   harfbuzz,
   icu,
-  libpng,
   libopus,
+  libpng,
   snappy,
   speechd-minimal,
   ## Gentoo
@@ -79,15 +79,15 @@
   libcap,
 
   # Necessary for USB audio devices.
-  pulseSupport ? true,
   libpulseaudio,
+  pulseSupport ? true,
 
-  gsettings-desktop-schemas,
   adwaita-icon-theme,
+  gsettings-desktop-schemas,
 
   # For video acceleration via VA-API (--enable-features=VaapiVideoDecoder)
-  libvaSupport ? true,
   libva,
+  libvaSupport ? true,
 
   # For Vulkan support (--enable-features=Vulkan)
   addDriverRunpath,
@@ -98,59 +98,59 @@ let
 
   deps =
     [
-      glib
+      alsa-lib
+      at-spi2-atk
+      at-spi2-core
+      atk
+      bzip2
+      cairo
+      coreutils
+      cups
+      curl
+      dbus
+      expat
+      flac
       fontconfig
       freetype
-      pango
-      cairo
+      gcc-unwrapped.lib
+      gdk-pixbuf
+      glib
+      harfbuzz
+      icu
+      libcap
+      libdrm
+      liberation_ttf
+      libexif
+      libglvnd
+      libkrb5
+      libpng
       libX11
-      libXi
-      atk
-      nss
-      nspr
+      libxcb
+      libXcomposite
       libXcursor
+      libXdamage
       libXext
       libXfixes
+      libXi
+      libxkbcommon
+      libXrandr
       libXrender
       libXScrnSaver
-      libXcomposite
-      libxcb
-      alsa-lib
-      libXdamage
-      libXtst
-      libXrandr
       libxshmfence
-      expat
-      cups
-      dbus
-      gdk-pixbuf
-      gcc-unwrapped.lib
-      systemd
-      libexif
-      pciutils
-      liberation_ttf
-      curl
-      util-linux
-      wget
-      flac
-      harfbuzz
-      icu
-      libpng
+      libXtst
+      mesa
+      nspr
+      nss
       opusWithCustomModes
+      pango
+      pciutils
+      pipewire
       snappy
       speechd-minimal
-      bzip2
-      libcap
-      at-spi2-atk
-      at-spi2-core
-      libkrb5
-      libdrm
-      libglvnd
-      mesa
-      coreutils
-      libxkbcommon
-      pipewire
+      systemd
+      util-linux
       wayland
+      wget
     ]
     ++ lib.optional pulseSupport libpulseaudio
     ++ lib.optional libvaSupport libva
@@ -170,17 +170,16 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    patchelf
     makeWrapper
+    patchelf
   ];
   buildInputs = [
-    # needed for GSETTINGS_SCHEMAS_PATH
-    gsettings-desktop-schemas
+    # needed for XDG_ICON_DIRS
+    adwaita-icon-theme
     glib
     gtk3
-
-    # needed for XDG_ICON_DIRS
-    gnome.adwaita-icon-theme
+    # needed for GSETTINGS_SCHEMAS_PATH
+    gsettings-desktop-schemas
   ];
 
   unpackPhase = ''
