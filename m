From: "Jonas Peterburs" <j.peterburs@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] jackbox-utility: refactor
Date: Wed, 10 Apr 2024 20:15:27 +0000
Message-ID: <303197.patch.4670c270c046@nixpkgs.nixlore.dev>
In-Reply-To: <303197@nixpkgs.nixlore.dev>
References: <303197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303197/commits/4670c270c0460c2bc05739c92d250f9b5a2dc596
X-GitHub-Login: jpeterburs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestions from code-review by @Aleksanaa
---
 pkgs/by-name/ja/jackbox-utility/package.nix | 45 ++++++++++++---------
 1 file changed, 25 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/ja/jackbox-utility/package.nix b/pkgs/by-name/ja/jackbox-utility/package.nix
index 5e6270395c59..8b3ac713201a 100644
--- a/pkgs/by-name/ja/jackbox-utility/package.nix
+++ b/pkgs/by-name/ja/jackbox-utility/package.nix
@@ -2,6 +2,8 @@
 , stdenvNoCC
 , fetchurl
 , unzip
+, makeDesktopItem
+, copyDesktopItems
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -15,38 +17,41 @@ stdenvNoCC.mkDerivation rec {
 
   dontUnpack = true;
 
-  nativeBuildInputs = [ unzip ];
+  nativeBuildInputs = [
+    unzip
+    copyDesktopItems
+  ];
 
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin $out/share/applications
+    mkdir -p $out/bin $out/share/pixmaps
     unzip -d $out/bin $src
-    mv $out/bin/JackboxUtility $out/bin/${pname}
-    chmod +x $out/bin/${pname}
+    cp $out/bin/data/flutter_assets/assets/logo.png $out/share/pixmaps/jackbox-utility.png
+    mv $out/bin/JackboxUtility $out/bin/jackbox-utility
+    chmod +x $out/bin/jackbox-utility
 
     runHook postInstall
   '';
 
-  postInstall = ''
-    cat << EOF > $out/share/applications/${pname}.desktop
-      [Desktop Entry]
-      Version=${version}
-      Type=Application
-      Name=JackboxUtility
-      Exec=$out/bin/${pname}
-      Icon=$out/bin/data/flutter_assets/assets/logo.png
-      Terminal=false
-      Comment=An app to download patches and launch Jackbox games
-    EOF
-    chmod +x $out/share/applications/${pname}.desktop
-  '';
+  desktopItems = [
+    (makeDesktopItem {
+      name = "JackboxUtility";
+      exec = "jackbox-utility";
+      icon = "jackbox-utility";
+      comment = meta.description;
+      desktopName = "JackboxUtility";
+      categories = [ "Game" "Utility" ];
+    })
+  ];
 
   meta = with lib; {
-    description = "An app to download patches and launch Jackbox games ";
-    homepage = "https://github.com/JackboxUtility/JackboxUtility";
-    license = licenses.gpl3;
+    description = "An app to download patches and launch Jackbox games";
+    homepage = "https://jackboxutility.com";
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ jpeterburs ];
     mainProgram = "jackbox-utility";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
 }
