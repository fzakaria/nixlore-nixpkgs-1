From: "savalet" <savinien.petitjean@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] winbox4: add MacOS aarch64 support
Date: Mon, 24 Feb 2025 22:35:42 +0000
Message-ID: <384876.patch.cbd57e1088f4@nixpkgs.nixlore.dev>
In-Reply-To: <384876@nixpkgs.nixlore.dev>
References: <384876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384876/commits/cbd57e1088f4a0bc99893beee7a58c3b66f1f646
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/winbox4/package.nix | 70 ++++++++++++++++++++---------
 1 file changed, 50 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/wi/winbox4/package.nix b/pkgs/by-name/wi/winbox4/package.nix
index 8c2a74aa6af7..1f466cfced7a 100644
--- a/pkgs/by-name/wi/winbox4/package.nix
+++ b/pkgs/by-name/wi/winbox4/package.nix
@@ -11,6 +11,7 @@
   makeWrapper,
   stdenvNoCC,
   unzip,
+  undmg,
   writeShellApplication,
   xorg,
   zlib,
@@ -20,21 +21,35 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "winbox";
   version = "4.0beta16";
 
-  src = fetchurl {
-    name = "WinBox_Linux-${finalAttrs.version}.zip";
-    url = "https://download.mikrotik.com/routeros/winbox/${finalAttrs.version}/WinBox_Linux.zip";
-    hash = "sha256-RZpsKew3BaId6+tcwUV6fniUpCH4wIP9ab6P5oE7OAk=";
-  };
+  src =
+    if stdenvNoCC.isDarwin then
+      fetchurl {
+        name = "WinBox-${finalAttrs.version}.dmg";
+        url = "https://download.mikrotik.com/routeros/winbox/${finalAttrs.version}/WinBox.dmg";
+        hash = "sha256-ZxvuEVx9BmFukPMEPKeqXQNW38ExSpnRcSuHdw6j+CI=";
+      }
+    else
+      fetchurl {
+        name = "WinBox_Linux-${finalAttrs.version}.zip";
+        url = "https://download.mikrotik.com/routeros/winbox/${finalAttrs.version}/WinBox_Linux.zip";
+        hash = "sha256-RZpsKew3BaId6+tcwUV6fniUpCH4wIP9ab6P5oE7OAk=";
+      };
 
   sourceRoot = ".";
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    copyDesktopItems
-    # makeBinaryWrapper does not support --run
-    makeWrapper
-    unzip
-  ];
+  nativeBuildInputs =
+    if stdenvNoCC.isDarwin then
+      [
+        undmg
+      ]
+    else
+      [
+        autoPatchelfHook
+        copyDesktopItems
+        # makeBinaryWrapper does not support --run
+        makeWrapper
+        unzip
+      ];
 
   buildInputs = [
     fontconfig
@@ -49,16 +64,28 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  installPhase = ''
-    runHook preInstall
+  installPhase =
+    if stdenvNoCC.isDarwin then
+      ''
+        runHook preInstall
+
+        mkdir -p $out/{bin,Applications}
+        cp -R "WinBox.app" "$out/Applications/WinBox.app"
+        ln -s "$out/Applications/WinBox.app/Contents/MacOS/WinBox" "$out/bin/WinBox"
 
-    install -Dm644 "assets/img/winbox.png" "$out/share/pixmaps/winbox.png"
-    install -Dm755 "WinBox" "$out/bin/WinBox"
+        runHook postInstall
+      ''
+    else
+      ''
+        runHook preInstall
 
-    wrapProgram "$out/bin/WinBox" --run "${lib.getExe finalAttrs.migrationScript}"
+        install -Dm644 "assets/img/winbox.png" "$out/share/pixmaps/winbox.png"
+        install -Dm755 "WinBox" "$out/bin/WinBox"
 
-    runHook postInstall
-  '';
+        wrapProgram "$out/bin/WinBox" --run "${lib.getExe finalAttrs.migrationScript}"
+
+        runHook postInstall
+      '';
 
   desktopItems = [
     (makeDesktopItem {
@@ -117,7 +144,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     changelog = "https://download.mikrotik.com/routeros/winbox/${finalAttrs.version}/CHANGELOG";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-darwin"
+    ];
     mainProgram = "WinBox";
     maintainers = with lib.maintainers; [
       Scrumplex
