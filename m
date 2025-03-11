From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windterm: 2.6.1 -> 2.7.0
Date: Tue, 11 Mar 2025 19:57:22 +0000
Message-ID: <389061.patch.2d57079b80c6@nixpkgs.nixlore.dev>
In-Reply-To: <389061@nixpkgs.nixlore.dev>
References: <389061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389061/commits/2d57079b80c65f215f17776633dd2907bfb65fc5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windterm/package.nix | 54 ++++++++++++++--------------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/wi/windterm/package.nix b/pkgs/by-name/wi/windterm/package.nix
index 9d267c70b08a..0fd7afc9d3e8 100644
--- a/pkgs/by-name/wi/windterm/package.nix
+++ b/pkgs/by-name/wi/windterm/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  unzip,
   autoPatchelfHook,
   fontconfig,
   freetype,
@@ -22,18 +23,18 @@
     path = "~";
   },
 }:
-stdenv.mkDerivation rec {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "windterm";
-  version = "2.6.1";
+  version = "2.7.0";
 
   src = fetchurl {
-    url = "https://github.com/kingToolbox/WindTerm/releases/download/2.6.0/WindTerm_${version}_Linux_Portable_x86_64.tar.gz";
-    hash = "sha256-JwTsfUkESl2vUx48TanKYAOVWw6q4xGY+i0PrN9GfpA=";
+    url = "https://github.com/kingToolbox/WindTerm/releases/download/${finalAttrs.version}/WindTerm_${finalAttrs.version}_Linux_Portable_x86_64.zip";
+    hash = "sha256-d5dpfutgI5AgUS4rVJaVpgw5s/0B/n67BH/VCiiJEDw=";
   };
 
-  dontBuild = true;
-
   nativeBuildInputs = [
+    unzip
     makeWrapper
     autoPatchelfHook
   ];
@@ -41,19 +42,19 @@ stdenv.mkDerivation rec {
   buildInputs = [
     xorg.libxcb
     xorg.xcbutil
+    xorg.libXtst
     xorg.xcbutilimage
     xorg.xcbutilkeysyms
     xorg.xcbutilrenderutil
-    libsForQt5.qt5.qtbase
-    libsForQt5.qt5.qtmultimedia
+    libsForQt5.qtbase
+    libsForQt5.qtmultimedia
+    gst_all_1.gst-plugins-base
     fontconfig
     freetype
     libGL
     glib
     alsa-lib
     pulseaudio
-    gst_all_1.gst-plugins-base
-    xorg.libXtst
     gtk3
     atk
     pango
@@ -62,33 +63,32 @@ stdenv.mkDerivation rec {
     (lib.getLib stdenv.cc.cc)
   ];
 
+  dontBuild = true;
+
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out
-    cp -r ./* $out/
-    find $out -type d -exec chmod 755 {} \;
-    find $out -type f -exec chmod 644 {} \;
-    find $out -type f -executable -exec chmod 755 {} \;
-    chmod 755 $out/WindTerm
-    mkdir -p $out/bin/ $out/share/applications/ $out/share/pixmaps/ $out/share/licenses/${pname}/
-    cat > $out/profiles.config <<EOF
+    mkdir -p $out/app $out/share/applications $out/share/pixmaps $out/share/licenses/windterm
+    cp --recursive --no-preserve=mode . $out/app/windterm
+    cat > $out/app/windterm/profiles.config <<EOF
     ${builtins.toJSON profiles}
     EOF
-    mv $out/license.txt $out/share/licenses/${pname}/license.txt
-    mv $out/windterm.desktop $out/share/applications/windterm.desktop
-    mv $out/windterm.png $out/share/pixmaps/windterm.png
-    substituteInPlace $out/share/applications/windterm.desktop \
-      --replace-fail "Exec=/usr/bin/windterm" "Exec=windterm"
+    install -Dm644 $out/app/windterm/license.txt $out/share/licenses/windterm/license.txt
+    install -Dm644 $out/app/windterm/windterm.png $out/share/pixmaps/windterm.png
+    substituteInPlace $out/app/windterm/windterm.desktop \
+      --replace-fail "/usr/bin/" ""
+    install -Dm644 $out/app/windterm/windterm.desktop $out/share/applications/windterm.desktop
+    chmod +x $out/app/windterm/WindTerm
 
     runHook postInstall
   '';
 
   dontWrapQtApps = true;
 
-  preFixup = ''
-    makeWrapper $out/WindTerm $out/bin/windterm \
-      --prefix QT_PLUGIN_PATH : "$out/lib" \
+  postFixup = ''
+    mkdir $out/bin
+    makeWrapper $out/app/windterm/WindTerm $out/bin/windterm \
+      --prefix QT_PLUGIN_PATH : $out/app/windterm/lib \
       ''${qtWrapperArgs[@]}
   '';
 
@@ -101,4 +101,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ ];
     platforms = [ "x86_64-linux" ];
   };
-}
+})
