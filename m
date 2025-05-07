From: "Johannes Fleck" <jfleck@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] artisan: build from source
Date: Wed, 07 May 2025 19:22:42 +0000
Message-ID: <405028.patch.83b4fe40dc65@nixpkgs.nixlore.dev>
In-Reply-To: <405028@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028/commits/83b4fe40dc65700218ddec04b8c8600aee00c7e1
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ar/artisan/package.nix | 115 +++++++++++++++++++++++++---
 1 file changed, 103 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
index 4ce2b76ebf1d..2234116c5ab2 100644
--- a/pkgs/by-name/ar/artisan/package.nix
+++ b/pkgs/by-name/ar/artisan/package.nix
@@ -1,22 +1,111 @@
 {
   lib,
-  appimageTools,
-  fetchurl,
+  stdenv,
+  fetchFromGitHub,
   nix-update-script,
+  python3,
+  makeWrapper,
+  qt6,
+  installShellFiles,
 }:
-appimageTools.wrapType2 (finalAttrs: {
+
+let
+  pythonEnv = python3.withPackages (
+    ps: with ps; [
+      aiohttp
+      aiohttp-jinja2
+      aiohttp-retry
+      arabic-reshaper
+      babel
+      bleak
+      colorspacious
+      cryptography
+      distro
+      jinja2
+      jmespath
+      keyring
+      lxml
+      matplotlib
+      numpy
+      openpyxl
+      packaging
+      paho-mqtt
+      persist-queue
+      phidget22
+      pillow
+      portalocker
+      prettytable
+      protobuf
+      psutil
+      pydantic
+      pyfulgur
+      pymodbus
+      pyqt6
+      pyserial
+      python-bidi
+      python-dateutil
+      python-snap7
+      python-statemachine
+      pyusb
+      qrcode
+      requests
+      requests-file
+      scipy
+      unidecode
+      websockets
+      wquantiles
+      xlrd
+      yoctopuce
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "artisan";
   version = "5.0.0";
-  src = fetchurl {
-    url = "https://github.com/artisan-roaster-scope/artisan/releases/download/v${finalAttrs.version}/${finalAttrs.pname}-linux-${finalAttrs.version}.AppImage";
-    hash = "sha256-mgnviWpJG0f3GeRTGnHNjPoddYL7VaKbYuHxzvMPEic=";
+
+  src = fetchFromGitHub {
+    owner = "artisan-roaster-scope";
+    repo = "artisan";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R57SqUBTLWmAnqAVcR+vgnV3Xl0ZIGCrtQ+UnthyMso=";
   };
 
-  extraPkgs = pkgs: [ pkgs.libgpg-error ];
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    pythonEnv
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qtwayland
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontWrapQtApps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/artisan
+    cp -r src/{artisan.py,artisanlib,help,includes,plus,proto,translations,uic} $out/share/artisan/
+
+    install -Dm444 src/debian/usr/share/applications/org.artisan_scope.artisan.desktop -t $out/share/applications
+    install -Dm444 src/debian/usr/share/metainfo/org.artisan_scope.artisan.metainfo.xml -t $out/share/metainfo
+    install -Dm444 src/artisan.png -t $out/share/pixmaps
+    install -Dm444 src/artisan.svg -t $out/share/icons/hicolor/scalable/apps
+    install -Dm444 src/artisan-*.xml -t $out/share/mime/packages
+    installManPage src/debian/usr/share/man/man1/artisan.1
+
+    makeWrapper ${pythonEnv.interpreter} $out/bin/artisan \
+      --add-flags "$out/share/artisan/artisan.py" \
+      "''${qtWrapperArgs[@]}"
 
-  extraInstallCommands = ''
-    install -m 444 -D ${finalAttrs.contents}/org.artisan_scope.artisan.desktop $out/share/applications/org.artisan_scope.artisan.desktop
-    install -m 444 -D ${finalAttrs.contents}/artisan.png $out/share/applications/artisan.png
+    runHook postInstall
   '';
 
   passthru.updateScript = nix-update-script {
@@ -30,8 +119,10 @@ appimageTools.wrapType2 (finalAttrs: {
     downloadPage = "https://github.com/artisan-roaster-scope/artisan/releases";
     license = lib.licenses.gpl3Only;
     mainProgram = "artisan";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [ bohreromir ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
   };
 })
