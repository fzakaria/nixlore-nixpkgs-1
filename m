From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] defold: refactor to a FHS env
Date: Mon, 17 Mar 2025 22:55:53 +0000
Message-ID: <390803.patch.980769cebd25@nixpkgs.nixlore.dev>
In-Reply-To: <390803@nixpkgs.nixlore.dev>
References: <390803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390803/commits/980769cebd25d095e7685cc56f9c73e9f9ee73f5
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defold downloads additional binaries on run-time, so it's impossible to
patch everything on build-time.
---
 pkgs/by-name/de/defold/package.nix | 88 +++++++++++++-----------------
 1 file changed, 39 insertions(+), 49 deletions(-)

diff --git a/pkgs/by-name/de/defold/package.nix b/pkgs/by-name/de/defold/package.nix
index fa9fcec5bdac..4034e68b770b 100644
--- a/pkgs/by-name/de/defold/package.nix
+++ b/pkgs/by-name/de/defold/package.nix
@@ -1,58 +1,23 @@
 {
-  autoPatchelfHook,
-  fetchFromGitHub,
   fetchzip,
   lib,
   libarchive,
   makeDesktopItem,
-  makeWrapper,
   stdenv,
-  alsa-lib,
-  glib,
-  gtk3,
-  jdk,
-  libgcc,
-  libGL,
-  xorg,
+  buildFHSEnv,
 }:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "defold";
+let
   version = "1.9.8";
 
-  src =
+  defold =
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchzip {
-        url = "https://github.com/defold/defold/releases/download/${finalAttrs.version}/Defold-x86_64-linux.zip";
+        url = "https://github.com/defold/defold/releases/download/${version}/Defold-x86_64-linux.zip";
         hash = "sha256-Pn7jNw8oFZfgn5vHuJ3H9n+6YQ9cTev9ntDFrCiJI9s=";
       }
     else
       throw "Unsupported system: ${stdenv.hostPlatform.system}";
 
-  nativeBuildInputs = [
-    makeWrapper
-    libarchive
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    glib
-    gtk3
-    jdk
-    libgcc.lib
-    libGL
-    xorg.libX11
-    xorg.libXext
-    xorg.libXi
-    xorg.libXrender
-    xorg.libXtst
-    xorg.libXxf86vm
-  ];
-
-  dontConfigure = true;
-  dontBuild = true;
-  doCheck = false;
-
   # https://github.com/defold/defold/blob/67542769598a1b794877c96f740f3f527f63f491/editor/src/clj/editor/app_view.clj#L2748
   desktopItem = makeDesktopItem {
     name = "Defold";
@@ -70,19 +35,41 @@ stdenv.mkDerivation (finalAttrs: {
     exec = "Defold";
     icon = "defold";
   };
+in
+buildFHSEnv {
+  pname = "defold";
+  inherit version;
 
-  installPhase = ''
-    runHook preInstall
+  targetPkgs =
+    pkgs:
+    (with pkgs; [
+      alsa-lib
+      glib
+      gtk3
+      jdk
+      libgcc.lib
+      libGL
+      libGLU
+      openal
+      xorg.libX11
+      xorg.libXext
+      xorg.libXi
+      xorg.libXrender
+      xorg.libXtst
+      xorg.libXxf86vm
+    ]);
 
-    mkdir -p $out/opt
-    cp -r . $out/opt/Defold
+  nativeBuildInputs = [
+    libarchive
+  ];
 
-    wrapProgram $out/opt/Defold/Defold \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
+  extraInstallCommands = ''
+    runHook preInstall
 
-    makeWrapper $out/opt/Defold/Defold $out/bin/Defold
+    mkdir -p $out/opt
+    cp -r ${defold} $out/opt/Defold
 
-    bsdtar -xf packages/defold-*.jar --strip-components 2 icons/document.iconset
+    bsdtar -xf ${defold}/packages/defold-*.jar --strip-components 2 icons/document.iconset
 
     install -Dm444 icon_16x16.png $out/share/icons/hicolor/16x16/apps/defold.png
     install -Dm444 icon_16x16@2x.png $out/share/icons/hicolor/32x32/apps/defold.png
@@ -90,11 +77,14 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm444 icon_128x128.png $out/share/icons/hicolor/128x128/apps/defold.png
     install -Dm444 icon_256x256.png $out/share/icons/hicolor/256x256/apps/defold.png
     install -Dm444 icon_256x256@2x.png $out/share/icons/hicolor/512x512/apps/defold.png
-    install -Dm444 -t $out/share/applications $desktopItem/share/applications/Defold.desktop
+    install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/Defold.desktop
 
     runHook postInstall
   '';
 
+  executableName = "Defold";
+  runScript = "Defold";
+
   meta = with lib; {
     description = "Defold is a completely free to use game engine for development of desktop, mobile and web games";
     homepage = "https://github.com/defold/defold";
@@ -104,4 +94,4 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [ musjj ];
   };
-})
+}
