From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: 2.6.0 -> 2.6.6; add darwin support; modernize
Date: Wed, 19 Mar 2025 17:00:13 +0000
Message-ID: <332358.c2737406872@nixpkgs.nixlore.dev>
In-Reply-To: <332358@nixpkgs.nixlore.dev>
References: <332358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332358#issuecomment-2737406872
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch has gotten me to the point where the application binary is built and starts:
```patch
diff --git a/pkgs/by-name/vc/vcv-rack/package.nix b/pkgs/by-name/vc/vcv-rack/package.nix
index 02bfbd9a79c5..d4ab3c936708 100644
--- a/pkgs/by-name/vc/vcv-rack/package.nix
+++ b/pkgs/by-name/vc/vcv-rack/package.nix
@@ -1,9 +1,9 @@
 {
   alsa-lib,
+  apple-sdk_13,
   cmake,
   copyDesktopItems,
   curl,
-  darwin,
   fetchFromBitbucket,
   fetchFromGitHub,
   ghc_filesystem,
@@ -22,6 +22,7 @@
   libsamplerate,
   makeDesktopItem,
   makeWrapper,
+  openssl,
   pkg-config,
   rtmidi,
   rsync,
@@ -112,14 +113,7 @@ let
         libjack2
         libpulseaudio
       ]
-      ++ lib.optionals stdenv.isDarwin (
-        with darwin.apple_sdk.frameworks;
-        [
-          AVFoundation
-          CoreAudio
-          Cocoa
-        ]
-      );
+      ++ lib.optional stdenv.isDarwin apple-sdk_13;
 
     cmakeFlags = [
       (lib.cmakeBool "RTAUDIO_API_ALSA" stdenv.isLinux)
@@ -159,7 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   patches = [
-    ./rack-minimize-vendoring.patch
+    # ./rack-minimize-vendoring.patch
   ];
 
   prePatch =
@@ -246,13 +240,19 @@ stdenv.mkDerivation (finalAttrs: {
       libpulseaudio
       zenity
     ]
-    ++ lib.optionals stdenv.isDarwin (
-      with darwin.apple_sdk.frameworks;
-      [
-        AVFoundation
-        CoreAudio
-      ]
-    );
+    ++ lib.optional stdenv.isDarwin apple-sdk_13;
+
+  NIX_LDFLAGS = "-lssl -lcrypto \
+        -lGLEW \
+        -lglfw \
+        -ljansson \
+        -lcurl \
+        -lspeexdsp \
+        -lsamplerate \
+        -larchive \
+        -lrtmidi \
+        -lrtaudio \
+        -lzstd";
 
   enableParallelBuilding = true;
 
```
https://github.com/user-attachments/assets/5a7d2faf-3b6f-43b9-a4fd-cf2ae0f0f68c
