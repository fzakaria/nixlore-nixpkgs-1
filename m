From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] appflowy: add darwin platform
Date: Mon, 15 Jul 2024 22:06:30 +0000
Message-ID: <327491.patch.a0c617a0a9f6@nixpkgs.nixlore.dev>
In-Reply-To: <327491@nixpkgs.nixlore.dev>
References: <327491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327491/commits/a0c617a0a9f6f4c885a3411043c87f9cf30df9ca
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/appflowy/default.nix | 37 +++++++++++++++----
 1 file changed, 30 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
index 830f6c52bee4..599166c1de41 100644
--- a/pkgs/applications/office/appflowy/default.nix
+++ b/pkgs/applications/office/appflowy/default.nix
@@ -11,20 +11,34 @@
 , libnotify
 }:
 
+let
+  dist = rec {
+    x86_64-linux = {
+      urlSuffix = "linux-x86_64.tar.gz";
+      hash = "sha256-PVlHPjr6aUkTp9x4MVC8cgebmdaUQXX6eV0/LfAmiJc=";
+    };
+    x86_64-darwin = {
+      urlSuffix = "macos-universal.zip";
+      hash = "sha256-gx+iMo2611uoR549gpBoHlp2h6zQtugPZnU9qbH6VIQ=";
+    };
+    aarch64-darwin = x86_64-darwin;
+  }."${stdenv.hostPlatform.system}";
+in
 stdenv.mkDerivation rec {
   pname = "appflowy";
   version = "0.6.4";
 
   src = fetchzip {
-    url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${version}/AppFlowy-${version}-linux-x86_64.tar.gz";
-    hash = "sha256-PVlHPjr6aUkTp9x4MVC8cgebmdaUQXX6eV0/LfAmiJc=";
+    url = "https://github.com/AppFlowy-IO/appflowy/releases/download/${version}/AppFlowy-${version}-${dist.urlSuffix}";
+    inherit (dist) hash;
     stripRoot = false;
   };
 
   nativeBuildInputs = [
-    autoPatchelfHook
     makeWrapper
     copyDesktopItems
+  ] ++ lib.optionals stdenv.isLinux [
+    autoPatchelfHook
   ];
 
   buildInputs = [
@@ -36,7 +50,7 @@ stdenv.mkDerivation rec {
   dontBuild = true;
   dontConfigure = true;
 
-  installPhase = ''
+  installPhase = lib.optionalString stdenv.isLinux ''
     runHook preInstall
 
     cd AppFlowy/
@@ -50,17 +64,26 @@ stdenv.mkDerivation rec {
     # Copy icon
     install -Dm444 data/flutter_assets/assets/images/flowy_logo.svg $out/share/icons/hicolor/scalable/apps/appflowy.svg
 
+    runHook postInstall
+  '' + lib.optionalString stdenv.isDarwin ''
+    runHook preInstall
+
+    mkdir -p $out/{Applications,bin}
+    cp -r ./AppFlowy.app $out/Applications/
+
     runHook postInstall
   '';
 
-  preFixup = ''
+  preFixup = lib.optionalString stdenv.isLinux ''
     # Add missing libraries to appflowy using the ones it comes with
     makeWrapper $out/opt/AppFlowy $out/bin/appflowy \
       --set LD_LIBRARY_PATH "$out/opt/lib/" \
       --prefix PATH : "${lib.makeBinPath [ xdg-user-dirs ]}"
+  '' + lib.optionalString stdenv.isDarwin ''
+    makeWrapper $out/Applications/AppFlowy.app/Contents/MacOS/AppFlowy $out/bin/appflowy
   '';
 
-  desktopItems = [
+  desktopItems = lib.optionals stdenv.isLinux [
     (makeDesktopItem {
       name = pname;
       desktopName = "AppFlowy";
@@ -78,7 +101,7 @@ stdenv.mkDerivation rec {
     license = licenses.agpl3Only;
     changelog = "https://github.com/AppFlowy-IO/appflowy/releases/tag/${version}";
     maintainers = with maintainers; [ darkonion0 ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [ "x86_64-linux" ] ++ platforms.darwin;
     mainProgram = "appflowy";
   };
 }
