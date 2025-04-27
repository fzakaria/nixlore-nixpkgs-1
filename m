From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] keymapp: add darwin platform
Date: Sun, 27 Apr 2025 09:08:26 +0000
Message-ID: <402237.patch.056358b26dc0@nixpkgs.nixlore.dev>
In-Reply-To: <402237@nixpkgs.nixlore.dev>
References: <402237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402237/commits/056358b26dc0c91ab8d49ec8c87df76b30f42d75
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keymapp/package.nix | 128 +++++++++++++++++-----------
 1 file changed, 79 insertions(+), 49 deletions(-)

diff --git a/pkgs/by-name/ke/keymapp/package.nix b/pkgs/by-name/ke/keymapp/package.nix
index ab67776b821d..b2470135e5a9 100644
--- a/pkgs/by-name/ke/keymapp/package.nix
+++ b/pkgs/by-name/ke/keymapp/package.nix
@@ -9,66 +9,96 @@
   webkitgtk_4_1,
   makeDesktopItem,
   copyDesktopItems,
+  undmg,
 }:
 let
-  desktopItem = makeDesktopItem {
-    name = "keymapp";
-    icon = "keymapp";
-    desktopName = "Keymapp";
-    categories = [
-      "Settings"
-      "HardwareSettings"
-    ];
-    type = "Application";
-    exec = "keymapp";
-  };
-in
-stdenv.mkDerivation rec {
   pname = "keymapp";
   version = "1.3.6";
-
-  src = fetchurl {
-    url = "https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-${version}.tar.gz";
-    hash = "sha256-LWO4aeNmGgZ+T41pb6HwC3tnwaiGviDIq63QMsrlkEc=";
+  meta = {
+    homepage = "https://www.zsa.io/flash/";
+    description = "Application for ZSA keyboards";
+    maintainers = with lib.maintainers; [
+      jankaifer
+      shawn8901
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    license = lib.licenses.unfree;
   };
 
-  nativeBuildInputs = [
-    copyDesktopItems
-    autoPatchelfHook
-    wrapGAppsHook4
-  ];
+  linux = stdenv.mkDerivation (finalAttrs: {
+    inherit pname version meta;
 
-  buildInputs = [
-    libusb1
-    webkitgtk_4_1
-    libsoup_3
-  ];
+    src = fetchurl {
+      url = "https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-${finalAttrs.version}.tar.gz";
+      hash = "sha256-LWO4aeNmGgZ+T41pb6HwC3tnwaiGviDIq63QMsrlkEc=";
+    };
 
-  sourceRoot = ".";
+    nativeBuildInputs = [
+      copyDesktopItems
+      autoPatchelfHook
+      wrapGAppsHook4
+    ];
 
-  installPhase = ''
-    runHook preInstall
+    buildInputs = [
+      libusb1
+      webkitgtk_4_1
+      libsoup_3
+    ];
 
-    install -m755 -D keymapp "$out/bin/keymapp"
-    install -Dm644 icon.png "$out/share/pixmaps/keymapp.png"
+    sourceRoot = ".";
 
-    runHook postInstall
-  '';
+    installPhase = ''
+      runHook preInstall
 
-  preFixup = ''
-    gappsWrapperArgs+=(--set-default '__NV_PRIME_RENDER_OFFLOAD' 1)
-  '';
+      install -m755 -D keymapp "$out/bin/keymapp"
+      install -Dm644 icon.png "$out/share/pixmaps/keymapp.png"
 
-  desktopItems = [ desktopItem ];
+      runHook postInstall
+    '';
 
-  meta = with lib; {
-    homepage = "https://www.zsa.io/flash/";
-    description = "Application for ZSA keyboards";
-    maintainers = with lib.maintainers; [
-      jankaifer
-      shawn8901
-    ];
-    platforms = platforms.linux;
-    license = lib.licenses.unfree;
-  };
-}
+    preFixup = ''
+      gappsWrapperArgs+=(--set-default '__NV_PRIME_RENDER_OFFLOAD' 1)
+    '';
+
+    desktopItem = makeDesktopItem {
+      name = "keymapp";
+      icon = "keymapp";
+      desktopName = "Keymapp";
+      categories = [
+        "Settings"
+        "HardwareSettings"
+      ];
+      type = "Application";
+      exec = "keymapp";
+    };
+  });
+
+  darwin = stdenv.mkDerivation (finalAttrs: {
+    inherit pname version meta;
+
+    src = fetchurl {
+      # Upstream does not provide archives of previous versions,
+      # therefore a capture using the wayback machine is used
+      url = "https://web.archive.org/web/20250427080926/https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-latest.dmg";
+      hash = "sha256-sn8IkSV8AEqm8z/TiS1399hITBC9lnSSjQn/k0xWl6I=";
+    };
+
+    dontPatch = true;
+    dontConfigure = true;
+    dontBuild = true;
+
+    nativeBuildInputs = [ undmg ];
+
+    sourceRoot = ".";
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/Applications
+      mv Keymapp.app $out/Applications
+
+      runHook postInstall
+    '';
+  });
+in
+if stdenv.hostPlatform.isDarwin then darwin else linux
