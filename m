From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quba: Add support for darwin
Date: Sat, 01 Mar 2025 04:35:37 +0000
Message-ID: <385983.patch.2beaf5e5a6af@nixpkgs.nixlore.dev>
In-Reply-To: <385983@nixpkgs.nixlore.dev>
References: <385983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385983/commits/2beaf5e5a6afa53b2f8a1943ff2bb17024ca8e24
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quba/package.nix | 69 +++++++++++++++++++++++---------
 1 file changed, 50 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/qu/quba/package.nix b/pkgs/by-name/qu/quba/package.nix
index 1be9b1a481a7..18e95f6bc801 100644
--- a/pkgs/by-name/qu/quba/package.nix
+++ b/pkgs/by-name/qu/quba/package.nix
@@ -1,12 +1,24 @@
 {
   lib,
+  stdenvNoCC,
   appimageTools,
   fetchurl,
+  _7zz,
 }:
 
 let
-  version = "1.4.2";
   pname = "quba";
+  version = "1.4.2";
+
+  meta = {
+    description = "Viewer for electronic invoices";
+    homepage = "https://github.com/ZUGFeRD/quba-viewer";
+    downloadPage = "https://github.com/ZUGFeRD/quba-viewer/releases";
+    license = lib.licenses.asl20;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ onny ];
+    platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
+  };
 
   src = fetchurl {
     url = "https://github.com/ZUGFeRD/quba-viewer/releases/download/v${version}/Quba-${version}.AppImage";
@@ -14,24 +26,43 @@ let
   };
 
   appimageContents = appimageTools.extractType1 { inherit pname version src; };
-in
-appimageTools.wrapType1 {
-  inherit pname version src;
 
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
-    cp -r ${appimageContents}/usr/share/icons $out/share
-  '';
+  linux = appimageTools.wrapType1 {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
 
-  meta = {
-    description = "Viewer for electronic invoices";
-    homepage = "https://github.com/ZUGFeRD/quba-viewer";
-    downloadPage = "https://github.com/ZUGFeRD/quba-viewer/releases";
-    license = lib.licenses.asl20;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ onny ];
-    platforms = [ "x86_64-linux" ];
+    extraInstallCommands = ''
+      install -m 444 -D ${appimageContents}/quba.desktop -t $out/share/applications
+      substituteInPlace $out/share/applications/quba.desktop \
+        --replace-fail 'Exec=AppRun' 'Exec=quba'
+      cp -r ${appimageContents}/usr/share/icons $out/share
+    '';
+  };
+
+  darwin = stdenvNoCC.mkDerivation {
+    inherit pname version meta;
+
+    src = fetchurl {
+      url = "https://github.com/ZUGFeRD/quba-viewer/releases/download/v${version}/Quba-${version}-universal.dmg";
+      hash = "sha256-q7va2D9AT0BoPhfkub/RFQxGyF12uFaCDpSYIxslqMc=";
+    };
+
+    unpackCmd = "7zz x -bd -osource -xr'!*/Applications' -xr'!*com.apple.provenance' $curSrc";
+
+    nativeBuildInputs = [ _7zz ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/Applications
+      mv Quba.app $out/Applications
+
+      runHook postInstall
+    '';
   };
-}
+in
+if stdenvNoCC.hostPlatform.isLinux then linux else darwin
