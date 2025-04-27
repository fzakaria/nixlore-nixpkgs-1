From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] keymapp: split linux and darwin into separate files
Date: Sun, 27 Apr 2025 09:08:27 +0000
Message-ID: <402237.patch.9d73295f719f@nixpkgs.nixlore.dev>
In-Reply-To: <402237@nixpkgs.nixlore.dev>
References: <402237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402237/commits/9d73295f719fd574fec8ed993703715c6ef3b216
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keymapp/darwin.nix  |  34 ++++++++
 pkgs/by-name/ke/keymapp/linux.nix   |  62 ++++++++++++++
 pkgs/by-name/ke/keymapp/package.nix | 121 +++++++++++-----------------
 3 files changed, 142 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/ke/keymapp/darwin.nix
 create mode 100644 pkgs/by-name/ke/keymapp/linux.nix

diff --git a/pkgs/by-name/ke/keymapp/darwin.nix b/pkgs/by-name/ke/keymapp/darwin.nix
new file mode 100644
index 000000000000..bc4e47ba76f9
--- /dev/null
+++ b/pkgs/by-name/ke/keymapp/darwin.nix
@@ -0,0 +1,34 @@
+{
+  stdenv,
+  undmg,
+  pname,
+  version,
+  src,
+  meta,
+  ...
+}:
+stdenv.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  nativeBuildInputs = [ undmg ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    mv Keymapp.app $out/Applications
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/ke/keymapp/linux.nix b/pkgs/by-name/ke/keymapp/linux.nix
new file mode 100644
index 000000000000..07f93bb5075a
--- /dev/null
+++ b/pkgs/by-name/ke/keymapp/linux.nix
@@ -0,0 +1,62 @@
+{
+  stdenv,
+  copyDesktopItems,
+  autoPatchelfHook,
+  wrapGAppsHook4,
+  makeDesktopItem,
+  libusb1,
+  webkitgtk_4_1,
+  libsoup_3,
+  pname,
+  version,
+  src,
+  meta,
+  ...
+}:
+stdenv.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    meta
+    ;
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    autoPatchelfHook
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libusb1
+    webkitgtk_4_1
+    libsoup_3
+  ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -m755 -D keymapp "$out/bin/keymapp"
+    install -Dm644 icon.png "$out/share/pixmaps/keymapp.png"
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(--set-default '__NV_PRIME_RENDER_OFFLOAD' 1)
+  '';
+
+  desktopItem = makeDesktopItem {
+    name = "keymapp";
+    icon = "keymapp";
+    desktopName = "Keymapp";
+    categories = [
+      "Settings"
+      "HardwareSettings"
+    ];
+    type = "Application";
+    exec = "keymapp";
+  };
+}
diff --git a/pkgs/by-name/ke/keymapp/package.nix b/pkgs/by-name/ke/keymapp/package.nix
index b2470135e5a9..d01ad8729826 100644
--- a/pkgs/by-name/ke/keymapp/package.nix
+++ b/pkgs/by-name/ke/keymapp/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  callPackage,
   autoPatchelfHook,
   wrapGAppsHook4,
   libusb1,
@@ -14,6 +15,25 @@
 let
   pname = "keymapp";
   version = "1.3.6";
+
+  sources = rec {
+    aarch64-darwin = {
+      # Upstream does not provide archives of previous versions,
+      # therefore a capture using the wayback machine is used
+      url = "https://web.archive.org/web/20250427080926/https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-latest.dmg";
+      hash = "sha256-sn8IkSV8AEqm8z/TiS1399hITBC9lnSSjQn/k0xWl6I=";
+    };
+    x86_64-darwin = aarch64-darwin;
+    aarch64-linux = {
+      url = "https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-${version}.tar.gz";
+      hash = "sha256-LWO4aeNmGgZ+T41pb6HwC3tnwaiGviDIq63QMsrlkEc=";
+    };
+    x86_64-linux = aarch64-linux;
+  };
+  src = fetchurl {
+    inherit (sources.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}")) url hash;
+  };
+
   meta = {
     homepage = "https://www.zsa.io/flash/";
     description = "Application for ZSA keyboards";
@@ -22,83 +42,34 @@ let
       shawn8901
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     license = lib.licenses.unfree;
   };
 
-  linux = stdenv.mkDerivation (finalAttrs: {
-    inherit pname version meta;
-
-    src = fetchurl {
-      url = "https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-${finalAttrs.version}.tar.gz";
-      hash = "sha256-LWO4aeNmGgZ+T41pb6HwC3tnwaiGviDIq63QMsrlkEc=";
-    };
-
-    nativeBuildInputs = [
-      copyDesktopItems
-      autoPatchelfHook
-      wrapGAppsHook4
-    ];
-
-    buildInputs = [
+in
+if stdenv.hostPlatform.isDarwin then
+  callPackage ./darwin.nix {
+    inherit
+      pname
+      version
+      src
+      meta
+      undmg
+      ;
+  }
+else
+  callPackage ./linux.nix {
+    inherit
+      pname
+      version
+      src
+      meta
       libusb1
-      webkitgtk_4_1
       libsoup_3
-    ];
-
-    sourceRoot = ".";
-
-    installPhase = ''
-      runHook preInstall
-
-      install -m755 -D keymapp "$out/bin/keymapp"
-      install -Dm644 icon.png "$out/share/pixmaps/keymapp.png"
-
-      runHook postInstall
-    '';
-
-    preFixup = ''
-      gappsWrapperArgs+=(--set-default '__NV_PRIME_RENDER_OFFLOAD' 1)
-    '';
-
-    desktopItem = makeDesktopItem {
-      name = "keymapp";
-      icon = "keymapp";
-      desktopName = "Keymapp";
-      categories = [
-        "Settings"
-        "HardwareSettings"
-      ];
-      type = "Application";
-      exec = "keymapp";
-    };
-  });
-
-  darwin = stdenv.mkDerivation (finalAttrs: {
-    inherit pname version meta;
-
-    src = fetchurl {
-      # Upstream does not provide archives of previous versions,
-      # therefore a capture using the wayback machine is used
-      url = "https://web.archive.org/web/20250427080926/https://oryx.nyc3.cdn.digitaloceanspaces.com/keymapp/keymapp-latest.dmg";
-      hash = "sha256-sn8IkSV8AEqm8z/TiS1399hITBC9lnSSjQn/k0xWl6I=";
-    };
-
-    dontPatch = true;
-    dontConfigure = true;
-    dontBuild = true;
-
-    nativeBuildInputs = [ undmg ];
-
-    sourceRoot = ".";
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/Applications
-      mv Keymapp.app $out/Applications
-
-      runHook postInstall
-    '';
-  });
-in
-if stdenv.hostPlatform.isDarwin then darwin else linux
+      webkitgtk_4_1
+      autoPatchelfHook
+      wrapGAppsHook4
+      copyDesktopItems
+      makeDesktopItem
+      ;
+  }
