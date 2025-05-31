From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vivaldi: clear up
Date: Sat, 31 May 2025 20:20:17 +0000
Message-ID: <412755.patch.3ec2c6ffcdb4@nixpkgs.nixlore.dev>
In-Reply-To: <412755@nixpkgs.nixlore.dev>
References: <412755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412755/commits/3ec2c6ffcdb447057303558ee26469586dfad431
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replaced qt5 with qt6 as dependency
- Removed isSnapshot option, only stable branch is built
- Updated build inputs and patching for qt6
- Adjusted wrapper setup and environment variables
- Updated maintainer in meta

(cherry picked from commit 6dae4461e9f3260a0a958d1e350f2b3a059a384a)
---
 pkgs/by-name/vi/vivaldi/package.nix | 57 ++++++++++++-----------------
 1 file changed, 24 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index a81ca5c5f2f8..f87840e7afe7 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -43,7 +43,7 @@
   atk,
   at-spi2-atk,
   at-spi2-core,
-  qt5,
+  qt6,
   libdrm,
   libgbm,
   vulkan-loader,
@@ -53,7 +53,6 @@
   makeWrapper,
   wayland,
   pipewire,
-  isSnapshot ? false,
   proprietaryCodecs ? false,
   vivaldi-ffmpeg-codecs ? null,
   enableWidevine ? false,
@@ -65,10 +64,6 @@
   libkrb5,
 }:
 
-let
-  branch = if isSnapshot then "snapshot" else "stable";
-  vivaldiName = if isSnapshot then "vivaldi-snapshot" else "vivaldi";
-in
 stdenv.mkDerivation rec {
   pname = "vivaldi";
   version = "7.4.3684.43";
@@ -81,7 +76,7 @@ stdenv.mkDerivation rec {
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   src = fetchurl {
-    url = "https://downloads.vivaldi.com/${branch}/vivaldi-${branch}_${version}-1_${suffix}.deb";
+    url = "https://downloads.vivaldi.com/stable/vivaldi-stable_${version}-1_${suffix}.deb";
     hash =
       {
         aarch64-linux = "sha256-/Zmxwm65HjIL/JdWJtvcgxk4Bj4VcTXr/px6eCJHy0I=";
@@ -91,14 +86,16 @@ stdenv.mkDerivation rec {
   };
 
   unpackPhase = ''
+    runHook preUnpack
     ar vx $src
     tar -xvf data.tar.xz
+    runHook postUnpack
   '';
 
   nativeBuildInputs = [
     patchelf
     makeWrapper
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ];
 
   dontWrapQtApps = true;
@@ -137,8 +134,8 @@ stdenv.mkDerivation rec {
       ffmpeg
       systemd
       libva
-      qt5.qtbase
-      qt5.qtwayland
+      qt6.qtbase
+      qt6.qtwayland
       freetype
       fontconfig
       libXrender
@@ -166,7 +163,7 @@ stdenv.mkDerivation rec {
     + lib.optionalString (stdenv.hostPlatform.is64bit) (
       ":" + lib.makeSearchPathOutput "lib" "lib64" buildInputs
     )
-    + ":$out/opt/${vivaldiName}/lib";
+    + ":$out/opt/vivaldi/lib";
 
   buildPhase =
     ''
@@ -176,15 +173,15 @@ stdenv.mkDerivation rec {
         patchelf \
           --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
           --set-rpath "${libPath}" \
-          opt/${vivaldiName}/$f
+          opt/vivaldi/$f
       done
 
-      for f in libGLESv2.so libqt5_shim.so ; do
-        patchelf --set-rpath "${libPath}" opt/${vivaldiName}/$f
+      for f in libGLESv2.so libqt5_shim.so libqt6_shim.so; do
+        patchelf --set-rpath "${libPath}" opt/vivaldi/$f
       done
     ''
     + lib.optionalString proprietaryCodecs ''
-      ln -s ${vivaldi-ffmpeg-codecs}/lib/libffmpeg.so opt/${vivaldiName}/libffmpeg.so.''${version%\.*\.*}
+      ln -s ${vivaldi-ffmpeg-codecs}/lib/libffmpeg.so opt/vivaldi/libffmpeg.so.''${version%\.*\.*}
     ''
     + ''
       echo "Finished patching Vivaldi binaries"
@@ -200,32 +197,29 @@ stdenv.mkDerivation rec {
       mkdir -p "$out"
       cp -r opt "$out"
       mkdir "$out/bin"
-      ln -s "$out/opt/${vivaldiName}/${vivaldiName}" "$out/bin/vivaldi"
+      ln -s "$out/opt/vivaldi/vivaldi" "$out/bin/vivaldi"
       mkdir -p "$out/share"
       cp -r usr/share/{applications,xfce4} "$out"/share
       substituteInPlace "$out"/share/applications/*.desktop \
-        --replace /usr/bin/${vivaldiName} "$out"/bin/vivaldi
+        --replace-fail /usr/bin/vivaldi "$out"/bin/vivaldi
       substituteInPlace "$out"/share/applications/*.desktop \
-        --replace vivaldi-stable vivaldi
+        --replace-fail vivaldi-stable vivaldi
       local d
       for d in 16 22 24 32 48 64 128 256; do
         mkdir -p "$out"/share/icons/hicolor/''${d}x''${d}/apps
         ln -s \
-          "$out"/opt/${vivaldiName}/product_logo_''${d}.png \
+          "$out"/opt/vivaldi/product_logo_''${d}.png \
           "$out"/share/icons/hicolor/''${d}x''${d}/apps/vivaldi.png
       done
       wrapProgram "$out/bin/vivaldi" \
         --add-flags ${lib.escapeShellArg commandLineArgs} \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-        --set-default FONTCONFIG_FILE "${fontconfig.out}/etc/fonts/fonts.conf" \
-        --set-default FONTCONFIG_PATH "${fontconfig.out}/etc/fonts" \
-        --suffix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}/ \
+        --prefix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}/ \
+        --prefix LD_LIBRARY_PATH : ${libPath} \
         --prefix PATH : ${coreutils}/bin \
-        ''${qtWrapperArgs[@]} \
-        ${lib.optionalString enableWidevine "--suffix LD_LIBRARY_PATH : ${libPath}"}
+        ''${qtWrapperArgs[@]}
     ''
     + lib.optionalString enableWidevine ''
-      ln -sf ${widevine-cdm}/share/google/chrome/WidevineCdm $out/opt/${vivaldiName}/WidevineCdm
+      ln -sf ${widevine-cdm}/share/google/chrome/WidevineCdm $out/opt/vivaldi/WidevineCdm
     ''
     + ''
       runHook postInstall
@@ -233,16 +227,13 @@ stdenv.mkDerivation rec {
 
   passthru.updateScript = ./update-vivaldi.sh;
 
-  meta = with lib; {
+  meta = {
     description = "Browser for our Friends, powerful and personal";
     homepage = "https://vivaldi.com";
-    license = licenses.unfree;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "vivaldi";
-    maintainers = with maintainers; [
-      otwieracz
-      badmutex
-    ];
+    maintainers = with lib.maintainers; [ rewine ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
