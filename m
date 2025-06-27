From: "norude" <fedor.tryfanau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] atlauncher: build from a .jar binary release Resolves #396123 as suggested by @GetPsyched in https://github.com/NixOS/nixpkgs/issues/396123#issuecomment-2918448613
Date: Fri, 27 Jun 2025 17:25:21 +0000
Message-ID: <420584.patch.766c3caa4cd5@nixpkgs.nixlore.dev>
In-Reply-To: <420584@nixpkgs.nixlore.dev>
References: <420584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420584/commits/766c3caa4cd5d7c08ef658a979ae862e0d9ffa21
X-GitHub-Login: norude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atlauncher/package.nix | 76 ++++++++++----------------
 1 file changed, 29 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index c894d159138b..52c7ed3caead 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -1,8 +1,9 @@
 {
-  fetchFromGitHub,
-  gradle_8,
+  copyDesktopItems,
+  fetchurl,
   jre,
   lib,
+  makeDesktopItem,
   makeWrapper,
   stdenvNoCC,
 
@@ -18,43 +19,26 @@
   udev,
   xorg,
 }:
-let
-  # "Deprecated Gradle features were used in this build, making it incompatible with Gradle 9.0."
-  gradle = gradle_8;
-in
+
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "atlauncher";
   version = "3.4.38.2";
 
-  src = fetchFromGitHub {
-    owner = "ATLauncher";
-    repo = "ATLauncher";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-x8ch8BdUckweuwEvsOxYG2M5UmbW4fRjF/jJ6feIjIA=";
+  src = fetchurl {
+    url = "https://github.com/ATLauncher/ATLauncher/releases/download/v${finalAttrs.version}/ATLauncher-${finalAttrs.version}.jar";
+    hash = "sha256-IKaHQwyT8DcLgwbanazkqIMUVGTsy4lqCwr5bvfHWGQ=";
   };
 
-  postPatch = ''
-    # exclude UI tests
-    sed -i "/test {/a\    exclude '**/BasicLauncherUiTest.class'" build.gradle
-  '';
-
-  nativeBuildInputs = [
-    gradle
-    makeWrapper
-  ];
-
-  mitmCache = gradle.fetchDeps {
-    inherit (finalAttrs) pname;
-    data = ./deps.json;
+  env.ICON = fetchurl {
+    url = "https://atlauncher.com/assets/images/logo.svg";
+    hash = "sha256-XoqpsgLmkpa2SdjZvPkgg6BUJulIBIeu6mBsJJCixfo=";
   };
 
-  doCheck = true;
+  dontUnpack = true;
 
-  gradleBuildTask = "shadowJar";
-
-  gradleFlags = [
-    "--exclude-task"
-    "createExe"
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
   ];
 
   installPhase =
@@ -75,8 +59,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ''
       runHook preInstall
 
-      mkdir -p $out/{bin,share/java}
-      cp build/libs/ATLauncher-${finalAttrs.version}.jar $out/share/java/ATLauncher.jar
+      mkdir -p $out/bin $out/share/java
+      cp $src $out/share/java/ATLauncher.jar
 
       makeWrapper ${lib.getExe jre} $out/bin/atlauncher \
         --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibraries}" \
@@ -84,22 +68,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         --add-flags "--working-dir \"\''${XDG_DATA_HOME:-\$HOME/.local/share}/ATLauncher\"" \
         --add-flags "--no-launcher-update"
 
+      mkdir -p $out/share/icons/hicolor/scalable/apps
+      cp $ICON $out/share/icons/hicolor/scalable/apps/atlauncher.svg
+
       runHook postInstall
     '';
 
-  postInstall =
-    let
-      packagingDir = "${finalAttrs.src}/packaging/linux/_common";
-    in
-    ''
-      install -D -m444 ${packagingDir}/atlauncher.desktop -t $out/share/applications
-      install -D -m444 ${packagingDir}/atlauncher.metainfo.xml -t $out/share/metainfo
-      install -D -m444 ${packagingDir}/atlauncher.png -t $out/share/pixmaps
-      install -D -m444 ${packagingDir}/atlauncher.svg -t $out/share/icons/hicolor/scalable/apps
-    '';
+  desktopItems = [
+    (makeDesktopItem {
+      categories = [ "Game" ];
+      desktopName = "ATLauncher";
+      exec = "atlauncher";
+      icon = "atlauncher";
+      name = "atlauncher";
+    })
+  ];
 
   meta = {
-    broken = stdenvNoCC.hostPlatform.isDarwin; # https://github.com/NixOS/nixpkgs/issues/356259
     changelog = "https://github.com/ATLauncher/ATLauncher/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "Simple and easy to use Minecraft launcher which contains many different modpacks for you to choose from and play";
     downloadPage = "https://atlauncher.com/downloads";
@@ -108,9 +93,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mainProgram = "atlauncher";
     maintainers = with lib.maintainers; [ getpsyched ];
     platforms = lib.platforms.all;
-    sourceProvenance = with lib.sourceTypes; [
-      fromSource
-      binaryBytecode # mitm cache
-    ];
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
   };
 })
