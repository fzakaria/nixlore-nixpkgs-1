From: "fbettag" <franz@bett.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Ledger-Live-Desktop: adds darwin package
Date: Thu, 31 Oct 2024 01:04:45 +0000
Message-ID: <352511.patch.685f3fff22c6@nixpkgs.nixlore.dev>
In-Reply-To: <352511@nixpkgs.nixlore.dev>
References: <352511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352511/commits/685f3fff22c69a05c8d4550bd66afb781be9de22
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ledger-live-desktop-darwin.nix            | 44 +++++++++++++++
 .../ledger-live-desktop-linux.nix             | 53 +++++++++++++++++++
 .../le/ledger-live-desktop/package.nix        | 47 +++-------------
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 106 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/applications/blockchains/ledger-live-desktop/ledger-live-desktop-darwin.nix
 create mode 100644 pkgs/applications/blockchains/ledger-live-desktop/ledger-live-desktop-linux.nix

diff --git a/pkgs/applications/blockchains/ledger-live-desktop/ledger-live-desktop-darwin.nix b/pkgs/applications/blockchains/ledger-live-desktop/ledger-live-desktop-darwin.nix
new file mode 100644
index 000000000000..fe7d6fdbe566
--- /dev/null
+++ b/pkgs/applications/blockchains/ledger-live-desktop/ledger-live-desktop-darwin.nix
@@ -0,0 +1,44 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  _7zz,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ledger-live-desktop";
+  version = "2.89.1";
+
+  src = fetchurl {
+    url = "https://download.live.ledger.com/ledger-live-desktop-${finalAttrs.version}-mac.dmg";
+    hash = "sha256-Q9cevGZy67YkCR6rkvqZiuPl/h+HyhXDyJnpn1OFfb0=";
+  };
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ _7zz ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r "Ledger Live.app" $out/Applications
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "App for Ledger hardware wallets";
+    homepage = "https://www.ledger.com/ledger-live/";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      andresilva
+      thedavidmeister
+      nyanloutre
+      RaghavSood
+      th0rgal
+    ];
+    platforms = platforms.darwin;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/applications/blockchains/ledger-live-desktop/ledger-live-desktop-linux.nix b/pkgs/applications/blockchains/ledger-live-desktop/ledger-live-desktop-linux.nix
new file mode 100644
index 000000000000..b509349f0ee1
--- /dev/null
+++ b/pkgs/applications/blockchains/ledger-live-desktop/ledger-live-desktop-linux.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchurl,
+  appimageTools,
+  makeWrapper,
+  imagemagick,
+}:
+
+let
+  pname = "ledger-live-desktop";
+  version = "2.89.1";
+
+  src = fetchurl {
+    url = "https://download.live.ledger.com/${pname}-${version}-linux-x86_64.AppImage";
+    hash = "sha256-PPoQnXDVf6Q6QPVE41guJL1vu7rW7mZdpRZjRME3Ue8=";
+  };
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands = ''
+    install -m 444 -D ${appimageContents}/ledger-live-desktop.desktop $out/share/applications/ledger-live-desktop.desktop
+    install -m 444 -D ${appimageContents}/ledger-live-desktop.png $out/share/icons/hicolor/1024x1024/apps/ledger-live-desktop.png
+    ${imagemagick}/bin/convert ${appimageContents}/ledger-live-desktop.png -resize 512x512 ledger-live-desktop_512.png
+    install -m 444 -D ledger-live-desktop_512.png $out/share/icons/hicolor/512x512/apps/ledger-live-desktop.png
+
+    wrapProgram "$out/bin/${pname}" \
+       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime}}"
+
+    substituteInPlace $out/share/applications/ledger-live-desktop.desktop \
+      --replace 'Exec=AppRun' 'Exec=${pname}'
+  '';
+
+  meta = with lib; {
+    description = "App for Ledger hardware wallets";
+    homepage = "https://www.ledger.com/ledger-live/";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      andresilva
+      thedavidmeister
+      nyanloutre
+      RaghavSood
+      th0rgal
+    ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "ledger-live-desktop";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/le/ledger-live-desktop/package.nix b/pkgs/by-name/le/ledger-live-desktop/package.nix
index c6697584e326..b85b6e63bbbf 100644
--- a/pkgs/by-name/le/ledger-live-desktop/package.nix
+++ b/pkgs/by-name/le/ledger-live-desktop/package.nix
@@ -1,43 +1,10 @@
-{ lib, fetchurl, appimageTools, makeWrapper, imagemagick }:
+{ stdenv, callPackage }:
 
 let
-  pname = "ledger-live-desktop";
-  version = "2.89.1";
-
-  src = fetchurl {
-    url = "https://download.live.ledger.com/${pname}-${version}-linux-x86_64.AppImage";
-    hash = "sha256-PPoQnXDVf6Q6QPVE41guJL1vu7rW7mZdpRZjRME3Ue8=";
-  };
-
-  appimageContents = appimageTools.extractType2 {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 rec {
-  inherit pname version src;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/ledger-live-desktop.desktop $out/share/applications/ledger-live-desktop.desktop
-    install -m 444 -D ${appimageContents}/ledger-live-desktop.png $out/share/icons/hicolor/1024x1024/apps/ledger-live-desktop.png
-    ${imagemagick}/bin/convert ${appimageContents}/ledger-live-desktop.png -resize 512x512 ledger-live-desktop_512.png
-    install -m 444 -D ledger-live-desktop_512.png $out/share/icons/hicolor/512x512/apps/ledger-live-desktop.png
-
-    wrapProgram "$out/bin/${pname}" \
-       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime}}"
-
-    substituteInPlace $out/share/applications/ledger-live-desktop.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-  '';
-
-  meta = with lib; {
-    description = "App for Ledger hardware wallets";
-    homepage = "https://www.ledger.com/ledger-live/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ andresilva thedavidmeister nyanloutre RaghavSood th0rgal ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "ledger-live-desktop";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  self = rec {
+    ledger-live-desktop = if stdenv.hostPlatform.isDarwin then
+      callPackage ./ledger-live-desktop-darwin.nix { }
+    else
+      callPackage ./ledger-live-desktop-linux.nix { };
   };
-}
+in self
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b233168231f9..4af1a6c2b319 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9373,6 +9373,8 @@ with pkgs;
     };
   };
 
+  inherit (callPackage ../applications/blockchains/ledger-live-desktop { }) ledger-live-desktop;
+
   muslCross = musl.override {
     stdenv = stdenvNoLibc;
   };
