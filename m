From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] obs-studio: make browser support optional
Date: Sun, 29 Dec 2024 17:41:02 +0000
Message-ID: <369193.patch.74b7941a4645@nixpkgs.nixlore.dev>
In-Reply-To: <369193@nixpkgs.nixlore.dev>
References: <369193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369193/commits/74b7941a4645cab57deb70fee3e5c31e7d7a7c22
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/obs-studio/default.nix | 42 ++++++++++---------
 1 file changed, 23 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 99cb6da36458..f4e19bd370ff 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -36,6 +36,7 @@
   alsa-lib,
   pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
   libpulseaudio,
+  browserSupport ? false, # FIXME: broken
   libcef,
   pciutils,
   pipewireSupport ? stdenv.hostPlatform.isLinux,
@@ -97,7 +98,6 @@ stdenv.mkDerivation (finalAttrs: {
       curl
       ffmpeg
       jansson
-      libcef
       libjack2
       libv4l
       libxkbcommon
@@ -135,10 +135,11 @@ stdenv.mkDerivation (finalAttrs: {
       pipewire
       libdrm
     ]
+    ++ optional browserSupport libcef
     ++ optional withFdk fdk_aac;
 
   # Copied from the obs-linuxbrowser
-  postUnpack = ''
+  postUnpack = lib.optionalString browserSupport ''
     mkdir -p cef/Release cef/Resources cef/libcef_dll_wrapper/
     for i in ${libcef}/share/cef/*; do
       ln -s $i cef/Release/
@@ -159,9 +160,6 @@ stdenv.mkDerivation (finalAttrs: {
     "nixpkgs-${if stdenv.hostPlatform.isDarwin then "darwin" else "linux"}"
     "-DOBS_VERSION_OVERRIDE=${finalAttrs.version}"
     "-Wno-dev" # kill dev warnings that are useless for packaging
-    # Add support for browser source
-    "-DENABLE_BROWSER=ON"
-    "-DCEF_ROOT_DIR=../../cef"
     "-DENABLE_JACK=ON"
     "-DENABLE_WEBRTC=ON"
     (lib.cmakeBool "ENABLE_QSV11" stdenv.hostPlatform.isx86_64)
@@ -170,7 +168,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "ENABLE_PULSEAUDIO" pulseaudioSupport)
     (lib.cmakeBool "ENABLE_PIPEWIRE" pipewireSupport)
     (lib.cmakeBool "ENABLE_AJA" false) # TODO: fix linking against libajantv2
-  ];
+    (lib.cmakeBool "ENABLE_BROWSER" browserSupport)
+  ] ++ lib.optional browserSupport "-DCEF_ROOT_DIR=../../cef";
 
   env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-error=deprecated-declarations"
@@ -192,6 +191,12 @@ stdenv.mkDerivation (finalAttrs: {
         ];
     in
     ''
+      qtWrapperArgs+=(
+        --prefix LD_LIBRARY_PATH : "$out/lib:${lib.makeLibraryPath wrapperLibraries}"
+        ''${gappsWrapperArgs[@]}
+      )
+    ''
+    + lib.optionalString browserSupport ''
       # Remove cef components before patchelf, otherwise it will fail
       rm $out/lib/obs-plugins/libcef.so
       rm $out/lib/obs-plugins/libEGL.so
@@ -199,21 +204,20 @@ stdenv.mkDerivation (finalAttrs: {
       rm $out/lib/obs-plugins/libvk_swiftshader.so
       rm $out/lib/obs-plugins/libvulkan.so.1
       rm $out/lib/obs-plugins/chrome-sandbox
-
-      qtWrapperArgs+=(
-        --prefix LD_LIBRARY_PATH : "$out/lib:${lib.makeLibraryPath wrapperLibraries}"
-        ''${gappsWrapperArgs[@]}
-      )
     '';
 
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    addDriverRunpath $out/lib/lib*.so
-    addDriverRunpath $out/lib/obs-plugins/*.so
-
-    # Link cef components again after patchelfing other libs
-    ln -s ${libcef}/lib/* $out/lib/obs-plugins/
-    ln -s ${libcef}/libexec/cef/* $out/lib/obs-plugins/
-  '';
+  postFixup = lib.concatStrings [
+    (lib.optionalString stdenv.hostPlatform.isLinux ''
+      addDriverRunpath $out/lib/lib*.so
+      addDriverRunpath $out/lib/obs-plugins/*.so
+    '')
+
+    (lib.optionalString browserSupport ''
+      # Link cef components again after patchelfing other libs
+      ln -s ${libcef}/lib/* $out/lib/obs-plugins/
+      ln -s ${libcef}/libexec/cef/* $out/lib/obs-plugins/
+    '')
+  ];
 
   passthru.updateScript = nix-update-script { };
 
