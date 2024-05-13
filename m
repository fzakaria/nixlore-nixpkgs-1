From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] eduke32: format with nixfmt-rfc-style
Date: Mon, 13 May 2024 22:45:08 +0000
Message-ID: <311494.patch.adabe50db8a3@nixpkgs.nixlore.dev>
In-Reply-To: <311494@nixpkgs.nixlore.dev>
References: <311494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311494/commits/adabe50db8a31303534bc44a105f69e7e89986a9
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eduke32/package.nix | 201 +++++++++++++++-------------
 1 file changed, 111 insertions(+), 90 deletions(-)

diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index 7c0f05c79784..0d40d52a49c5 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -1,29 +1,36 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, makeWrapper
-, pkg-config
-, nasm
-, makeDesktopItem
-, copyDesktopItems
-, alsa-lib
-, flac
-, gtk2
-, libvorbis
-, libvpx
-, libGL
-, SDL2
-, SDL2_mixer
-, darwin
-, graphicsmagick
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  makeWrapper,
+  pkg-config,
+  nasm,
+  makeDesktopItem,
+  copyDesktopItems,
+  alsa-lib,
+  flac,
+  gtk2,
+  libvorbis,
+  libvpx,
+  libGL,
+  SDL2,
+  SDL2_mixer,
+  darwin,
+  graphicsmagick,
 }:
 
 let
-  inherit (darwin.apple_sdk.frameworks) AGL Cocoa GLUT OpenGL;
+  inherit (darwin.apple_sdk.frameworks)
+    AGL
+    Cocoa
+    GLUT
+    OpenGL
+    ;
   wrapper = "eduke32-wrapper";
   swWrapper = "voidsw-wrapper";
 
-in stdenv.mkDerivation (finalAttrs: {
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "eduke32";
   version = "0-unstable-2024-02-17";
 
@@ -41,43 +48,50 @@ in stdenv.mkDerivation (finalAttrs: {
     ./convert-bmp-to-png.diff
   ];
 
-  buildInputs = [
-    flac
-    libvorbis
-    libvpx
-    SDL2
-    SDL2_mixer
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-    gtk2
-    libGL
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    AGL
-    Cocoa
-    GLUT
-    OpenGL
-  ];
-
-  nativeBuildInputs = [
-    makeWrapper
-    pkg-config
-    copyDesktopItems
-    graphicsmagick
-  ] ++ lib.optionals (stdenv.hostPlatform.system == "i686-linux") [
-    nasm
-  ];
-
-  postPatch = ''
-    substituteInPlace source/imgui/src/imgui_impl_sdl2.cpp \
-      --replace-fail '#include <SDL.h>' '#include <SDL2/SDL.h>' \
-      --replace-fail '#include <SDL_syswm.h>' '#include <SDL2/SDL_syswm.h>' \
-      --replace-fail '#include <SDL_vulkan.h>' '#include <SDL2/SDL_vulkan.h>'
-  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-    for f in glad.c glad_wgl.c ; do
-      substituteInPlace source/glad/src/$f \
-        --replace-fail libGL.so ${libGL}/lib/libGL.so
-    done
-  '';
+  buildInputs =
+    [
+      flac
+      libvorbis
+      libvpx
+      SDL2
+      SDL2_mixer
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+      gtk2
+      libGL
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      AGL
+      Cocoa
+      GLUT
+      OpenGL
+    ];
+
+  nativeBuildInputs =
+    [
+      makeWrapper
+      pkg-config
+      copyDesktopItems
+      graphicsmagick
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.system == "i686-linux") [
+      nasm
+    ];
+
+  postPatch =
+    ''
+      substituteInPlace source/imgui/src/imgui_impl_sdl2.cpp \
+        --replace-fail '#include <SDL.h>' '#include <SDL2/SDL.h>' \
+        --replace-fail '#include <SDL_syswm.h>' '#include <SDL2/SDL_syswm.h>' \
+        --replace-fail '#include <SDL_vulkan.h>' '#include <SDL2/SDL_vulkan.h>'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      for f in glad.c glad_wgl.c ; do
+        substituteInPlace source/glad/src/$f \
+          --replace-fail libGL.so ${libGL}/lib/libGL.so
+      done
+    '';
 
   makeFlags = [
     "SDLCONFIG=${SDL2}/bin/sdl2-config"
@@ -111,44 +125,51 @@ in stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 -t $out/bin eduke32 mapster32 voidsw wangulator
-  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-    makeWrapper $out/bin/eduke32 $out/bin/${wrapper} \
-      --set-default EDUKE32_DATA_DIR /var/lib/games/eduke32 \
-      --add-flags '-g "$EDUKE32_DATA_DIR/DUKE3D.GRP"'
-    makeWrapper $out/bin/voidsw $out/bin/${swWrapper} \
-      --set-default EDUKE32_DATA_DIR /var/lib/games/eduke32 \
-      --add-flags '-g"$EDUKE32_DATA_DIR/SW.GRP"'
-    mkdir -p $out/share/icons/hicolor/scalable/apps
-    gm convert "./source/duke3d/rsrc/game_icon.ico[10]" $out/share/icons/hicolor/scalable/apps/eduke32.png
-    install -Dm644 ./source/sw/rsrc/game_icon.svg $out/share/icons/hicolor/scalable/apps/voidsw.svg
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications/EDuke32.app/Contents/MacOS
-    mkdir -p $out/Applications/Mapster32.app/Contents/MacOS
-    mkdir -p $out/Applications/VoidSW.app/Contents/MacOS
-    mkdir -p $out/Applications/Wangulator.app/Contents/MacOS
-
-    cp -r platform/Apple/bundles/EDuke32.app/* $out/Applications/EDuke32.app/
-    cp -r platform/Apple/bundles/Mapster32.app/* $out/Applications/Mapster32.app/
-    cp -r platform/Apple/bundles/VoidSW.app/* $out/Applications/VoidSW.app/
-    cp -r platform/Apple/bundles/Wangulator.app/* $out/Applications/Wangulator.app/
-
-    ln -sf $out/bin/eduke32 $out/Applications/EDuke32.app/Contents/MacOS/eduke32
-    ln -sf $out/bin/mapster32 $out/Applications/Mapster32.app/Contents/MacOS/mapster32
-    ln -sf $out/bin/voidsw $out/Applications/VoidSW.app/Contents/MacOS/voidsw
-    ln -sf $out/bin/wangulator $out/Applications/Wangulator.app/Contents/MacOS/wangulator
-  '' + ''
-    runHook postInstall
-  '';
+  installPhase =
+    ''
+      runHook preInstall
+
+      install -Dm755 -t $out/bin eduke32 mapster32 voidsw wangulator
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      makeWrapper $out/bin/eduke32 $out/bin/${wrapper} \
+        --set-default EDUKE32_DATA_DIR /var/lib/games/eduke32 \
+        --add-flags '-g "$EDUKE32_DATA_DIR/DUKE3D.GRP"'
+      makeWrapper $out/bin/voidsw $out/bin/${swWrapper} \
+        --set-default EDUKE32_DATA_DIR /var/lib/games/eduke32 \
+        --add-flags '-g"$EDUKE32_DATA_DIR/SW.GRP"'
+      mkdir -p $out/share/icons/hicolor/scalable/apps
+      gm convert "./source/duke3d/rsrc/game_icon.ico[10]" $out/share/icons/hicolor/scalable/apps/eduke32.png
+      install -Dm644 ./source/sw/rsrc/game_icon.svg $out/share/icons/hicolor/scalable/apps/voidsw.svg
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications/EDuke32.app/Contents/MacOS
+      mkdir -p $out/Applications/Mapster32.app/Contents/MacOS
+      mkdir -p $out/Applications/VoidSW.app/Contents/MacOS
+      mkdir -p $out/Applications/Wangulator.app/Contents/MacOS
+
+      cp -r platform/Apple/bundles/EDuke32.app/* $out/Applications/EDuke32.app/
+      cp -r platform/Apple/bundles/Mapster32.app/* $out/Applications/Mapster32.app/
+      cp -r platform/Apple/bundles/VoidSW.app/* $out/Applications/VoidSW.app/
+      cp -r platform/Apple/bundles/Wangulator.app/* $out/Applications/Wangulator.app/
+
+      ln -sf $out/bin/eduke32 $out/Applications/EDuke32.app/Contents/MacOS/eduke32
+      ln -sf $out/bin/mapster32 $out/Applications/Mapster32.app/Contents/MacOS/mapster32
+      ln -sf $out/bin/voidsw $out/Applications/VoidSW.app/Contents/MacOS/voidsw
+      ln -sf $out/bin/wangulator $out/Applications/Wangulator.app/Contents/MacOS/wangulator
+    ''
+    + ''
+      runHook postInstall
+    '';
 
   meta = {
     description = "Enhanched port of Duke Nukem 3D for various platforms";
     homepage = "http://eduke32.com";
     license = with lib.licenses; [ gpl2Plus ];
-    maintainers = with lib.maintainers; [ mikroskeem sander ];
+    maintainers = with lib.maintainers; [
+      mikroskeem
+      sander
+    ];
     platforms = lib.platforms.all;
   };
 })
