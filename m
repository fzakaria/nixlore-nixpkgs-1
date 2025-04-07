From: "emaryn" <197520219+emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] protonup-qt: refactor
Date: Mon, 07 Apr 2025 21:18:34 +0000
Message-ID: <396920.patch.c191828d588b@nixpkgs.nixlore.dev>
In-Reply-To: <396920@nixpkgs.nixlore.dev>
References: <396920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396920/commits/c191828d588b2aed59da8179388a37c5b4cef6f4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/protonup-qt/default.nix | 44 +++++++++++--------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/misc/protonup-qt/default.nix b/pkgs/applications/misc/protonup-qt/default.nix
index ac0fd3ad52f3..2034a0f939af 100644
--- a/pkgs/applications/misc/protonup-qt/default.nix
+++ b/pkgs/applications/misc/protonup-qt/default.nix
@@ -1,39 +1,45 @@
 {
+  lib,
   appimageTools,
   fetchurl,
-  lib,
+  makeWrapper,
 }:
-let
+
+appimageTools.wrapAppImage rec {
   pname = "protonup-qt";
   version = "2.12.0";
-  src = fetchurl {
-    url = "https://github.com/DavidoTek/ProtonUp-Qt/releases/download/v${version}/ProtonUp-Qt-${version}-x86_64.AppImage";
-    hash = "sha256-8MeHSy3XW1oXAD2xrDSIB0ZLJxtk5UBIMpDRTPF9ksU=";
+
+  src = appimageTools.extractType2 {
+    inherit pname version;
+    src = fetchurl {
+      url = "https://github.com/DavidoTek/ProtonUp-Qt/releases/download/v${version}/ProtonUp-Qt-${version}-x86_64.AppImage";
+      hash = "sha256-8MeHSy3XW1oXAD2xrDSIB0ZLJxtk5UBIMpDRTPF9ksU=";
+    };
   };
-  appimageContents = appimageTools.extractType2 { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
+
+  nativeBuildInputs = [ makeWrapper ];
 
   extraInstallCommands = ''
-    mkdir -p $out/share/{applications,pixmaps}
-    cp ${appimageContents}/net.davidotek.pupgui2.desktop $out/share/applications/${pname}.desktop
-    cp ${appimageContents}/net.davidotek.pupgui2.png $out/share/pixmaps/${pname}.png
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=net.davidotek.pupgui2' 'Exec=${pname}' \
-      --replace 'Icon=net.davidotek.pupgui2' 'Icon=${pname}'
+    install -Dm644 ${src}/net.davidotek.pupgui2.desktop $out/share/applications/protonup-qt.desktop
+    install -Dm644 ${src}/net.davidotek.pupgui2.png $out/share/pixmaps/protonup-qt.png
+    substituteInPlace $out/share/applications/protonup-qt.desktop \
+      --replace-fail "Exec=net.davidotek.pupgui2" "Exec=protonup-qt" \
+      --replace-fail "Icon=net.davidotek.pupgui2" "Icon=protonup-qt"
+    wrapProgram $out/bin/protonup-qt \
+      --unset QT_PLUGIN_PATH \
+      --unset QML2_IMPORT_PATH
   '';
 
   extraPkgs = pkgs: with pkgs; [ zstd ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://davidotek.github.io/protonup-qt/";
     description = "Install and manage Proton-GE and Luxtorpeda for Steam and Wine-GE for Lutris with this graphical user interface";
-    license = licenses.gpl3;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.gpl3Plus;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     mainProgram = "protonup-qt";
     changelog = "https://github.com/DavidoTek/ProtonUp-Qt/releases/tag/v${version}";
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ michaelBelsanti ];
+    maintainers = with lib.maintainers; [ michaelBelsanti ];
   };
 }
