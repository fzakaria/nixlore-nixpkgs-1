From: =?utf-8?q?=C3=93lafur_Bjarki_Bogason?= <olafur@genkiinstruments.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] cardinal: fortmat using `nixfmt-rfc-style`
Date: Tue, 03 Dec 2024 14:56:38 +0000
Message-ID: <361468.patch.fc7877c9d034@nixpkgs.nixlore.dev>
In-Reply-To: <361468@nixpkgs.nixlore.dev>
References: <361468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361468/commits/fc7877c9d034452e6b78117c6c49a1741b6ebbf9
X-GitHub-Login: multivac61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cardinal/package.nix | 112 +++++++++++++++------------
 1 file changed, 61 insertions(+), 51 deletions(-)

diff --git a/pkgs/by-name/ca/cardinal/package.nix b/pkgs/by-name/ca/cardinal/package.nix
index 3ee1371807c7..4ac631d361f3 100644
--- a/pkgs/by-name/ca/cardinal/package.nix
+++ b/pkgs/by-name/ca/cardinal/package.nix
@@ -1,29 +1,30 @@
-{ stdenv
-, apple-sdk_15
-, fetchurl
-, cmake
-, dbus
-, fftwFloat
-, file
-, freetype
-, jansson
-, lib
-, libGL
-, libX11
-, libXcursor
-, libXext
-, libXrandr
-, libarchive
-, libjack2
-, liblo
-, libsamplerate
-, libsndfile
-, makeWrapper
-, pkg-config
-, python3
-, speexdsp
-, libglvnd
-, headless ? false
+{
+  stdenv,
+  apple-sdk_15,
+  fetchurl,
+  cmake,
+  dbus,
+  fftwFloat,
+  file,
+  freetype,
+  jansson,
+  lib,
+  libGL,
+  libX11,
+  libXcursor,
+  libXext,
+  libXrandr,
+  libarchive,
+  libjack2,
+  liblo,
+  libsamplerate,
+  libsndfile,
+  makeWrapper,
+  pkg-config,
+  python3,
+  speexdsp,
+  libglvnd,
+  headless ? false,
 }:
 
 stdenv.mkDerivation rec {
@@ -51,31 +52,35 @@ stdenv.mkDerivation rec {
     python3
   ];
 
-  buildInputs = [
-    dbus
-    fftwFloat
-    freetype
-    jansson
-    libarchive
-    liblo
-    libsamplerate
-    libsndfile
-    speexdsp
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libGL
-    libX11
-    libXcursor
-    libXext
-    libXrandr
-    libglvnd # libGL.so
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin ([
-    apple-sdk_15
-  ]);
+  buildInputs =
+    [
+      dbus
+      fftwFloat
+      freetype
+      jansson
+      libarchive
+      liblo
+      libsamplerate
+      libsndfile
+      speexdsp
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libGL
+      libX11
+      libXcursor
+      libXext
+      libXrandr
+      libglvnd # libGL.so
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin ([
+      apple-sdk_15
+    ]);
 
   hardeningDisable = [ "format" ];
-  makeFlags = lib.optional headless "HEADLESS=true" ++ [ "SYSDEPS=true" "PREFIX=$(out)" ];
+  makeFlags = lib.optional headless "HEADLESS=true" ++ [
+    "SYSDEPS=true"
+    "PREFIX=$(out)"
+  ];
 
   postInstall = lib.optionals stdenv.hostPlatform.isLinux ''
     wrapProgram $out/bin/Cardinal \
@@ -88,7 +93,8 @@ stdenv.mkDerivation rec {
     rm -f $out/bin/CardinalNative
   '';
 
-  installPhase = if stdenv.hostPlatform.isDarwin then
+  installPhase =
+    if stdenv.hostPlatform.isDarwin then
       ''
         mkdir -p $out/bin $out/lib/{lv2,clap,vst,vst3} $out/share/{cardinal,doc/cardinal/docs}
         cp -rf bin/*.lv2      $out/lib/lv2/
@@ -112,7 +118,11 @@ stdenv.mkDerivation rec {
     description = "Plugin wrapper around VCV Rack";
     homepage = "https://github.com/DISTRHO/cardinal";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ magnetophon PowerUser64 multivac61 ];
+    maintainers = with lib.maintainers; [
+      magnetophon
+      PowerUser64
+      multivac61
+    ];
     mainProgram = "Cardinal";
     platforms = lib.platforms.all;
   };
