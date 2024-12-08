From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] golden-cheetah-bin: add darwin version
Date: Sun, 08 Dec 2024 17:08:22 +0000
Message-ID: <363290.patch.c9448252dd3c@nixpkgs.nixlore.dev>
In-Reply-To: <363290@nixpkgs.nixlore.dev>
References: <363290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363290/commits/c9448252dd3cd48d53e1f3a5ba9ea0d6b1d1d7fc
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/by-name/go/golden-cheetah-bin/darwin.nix | 44 ++++++++++++++
 pkgs/by-name/go/golden-cheetah-bin/linux.nix  | 45 +++++++++++++++
 .../by-name/go/golden-cheetah-bin/package.nix | 57 +++++++------------
 3 files changed, 110 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/go/golden-cheetah-bin/darwin.nix
 create mode 100644 pkgs/by-name/go/golden-cheetah-bin/linux.nix

diff --git a/pkgs/by-name/go/golden-cheetah-bin/darwin.nix b/pkgs/by-name/go/golden-cheetah-bin/darwin.nix
new file mode 100644
index 000000000000..da1c3976fafd
--- /dev/null
+++ b/pkgs/by-name/go/golden-cheetah-bin/darwin.nix
@@ -0,0 +1,44 @@
+{
+  fetchurl,
+  stdenv,
+  makeWrapper,
+  undmg,
+  pname,
+  commonMeta,
+  version,
+}:
+
+stdenv.mkDerivation {
+  inherit
+    pname
+    version
+    ;
+
+  src = fetchurl {
+    url = "https://github.com/GoldenCheetah/GoldenCheetah/releases/download/v${version}/GoldenCheetah_v${builtins.substring 0 7 version}_x64.dmg";
+    hash = "sha256-GGe8pGf16FWqN9uaStnGOtOeKDB44VBD7QwHkaZb7wY=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    undmg
+  ];
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/Applications/GoldenCheetah.app"
+    cp -r * "$out/Applications/GoldenCheetah.app/"
+    makeWrapper "$out/Applications/GoldenCheetah.app/Contents/MacOS/GoldenCheetah" "$out/bin/GoldenCheetah"
+    runHook postInstall
+  '';
+  meta = {
+    inherit (commonMeta)
+      description
+      platforms
+      maintainers
+      license
+      sourceProvenance
+      ;
+  };
+}
diff --git a/pkgs/by-name/go/golden-cheetah-bin/linux.nix b/pkgs/by-name/go/golden-cheetah-bin/linux.nix
new file mode 100644
index 000000000000..01c5a7e71af3
--- /dev/null
+++ b/pkgs/by-name/go/golden-cheetah-bin/linux.nix
@@ -0,0 +1,45 @@
+{
+  appimageTools,
+  fetchurl,
+  pname,
+  commonMeta,
+  version,
+}:
+
+appimageTools.wrapType2 rec {
+  inherit
+    pname
+    version
+    ;
+  src = fetchurl {
+    url = "https://github.com/GoldenCheetah/GoldenCheetah/releases/download/v${version}/GoldenCheetah_v${builtins.substring 0 7 version}_x64.AppImage";
+    hash = "sha256-S1YDg7opoYflL/3h+lP1SNwXpJHaN3+iE3waSjWtN6o=";
+  };
+
+  extraPkgs = pkgs: [
+    pkgs.R
+    pkgs.zlib
+    pkgs.libusb-compat-0_1
+  ];
+
+  appimageContents = appimageTools.extract { inherit pname src version; };
+
+  extraInstallCommands = ''
+    mv $out/bin/${pname} $out/bin/GoldenCheetah
+    mkdir -p $out/share/applications
+    mkdir -p $out/share/pixmaps
+    cp ${appimageContents}/GoldenCheetah.desktop $out/share/applications/
+    substituteInPlace $out/share/applications/GoldenCheetah.desktop --replace-fail \
+      "Exec=GoldenCheetah" "Exec=QT_PLUGIN_PATH= GoldenCheetah"
+    cp ${appimageContents}/gc.png $out/share/pixmaps/
+  '';
+  meta = {
+    inherit (commonMeta)
+      description
+      platforms
+      maintainers
+      license
+      sourceProvenance
+      ;
+  };
+}
diff --git a/pkgs/by-name/go/golden-cheetah-bin/package.nix b/pkgs/by-name/go/golden-cheetah-bin/package.nix
index 8ce224dfefd6..a01685df7974 100644
--- a/pkgs/by-name/go/golden-cheetah-bin/package.nix
+++ b/pkgs/by-name/go/golden-cheetah-bin/package.nix
@@ -1,47 +1,20 @@
 {
-  appimageTools,
   lib,
-  fetchurl,
-  nix-update-script,
   stdenv,
+  callPackage,
 }:
-let
 
+let
   pname = "golden-cheetah";
   version = "3.7-DEV2410";
 
-  src = fetchurl {
-    url = "https://github.com/GoldenCheetah/GoldenCheetah/releases/download/v${version}/GoldenCheetah_v${builtins.substring 0 7 version}_x64.AppImage";
-    hash = "sha256-S1YDg7opoYflL/3h+lP1SNwXpJHaN3+iE3waSjWtN6o=";
-  };
-
-  appimageContents = appimageTools.extract { inherit pname src version; };
-in
-appimageTools.wrapType2 {
-  inherit pname src version;
-
-  extraPkgs = pkgs: [
-    pkgs.R
-    pkgs.zlib
-    pkgs.libusb-compat-0_1
-  ];
-
-  extraInstallCommands = ''
-    mv $out/bin/${pname} $out/bin/GoldenCheetah
-    mkdir -p $out/share/applications
-    mkdir -p $out/share/pixmaps
-    cp ${appimageContents}/GoldenCheetah.desktop $out/share/applications/
-    substituteInPlace $out/share/applications/GoldenCheetah.desktop --replace-fail \
-      "Exec=GoldenCheetah" "Exec=QT_PLUGIN_PATH= GoldenCheetah"
-    cp ${appimageContents}/gc.png $out/share/pixmaps/
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
+  commonMeta = {
     description = "Performance software for cyclists, runners and triathletes. This version includes the API Tokens for e.g. Strava";
-    platforms = lib.platforms.linux;
-    broken = !stdenv.hostPlatform.isx86_64;
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
     maintainers = with lib.maintainers; [
       gador
       adamcstephens
@@ -49,4 +22,16 @@ appimageTools.wrapType2 {
     license = lib.licenses.gpl2Plus;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
-}
+in
+
+if stdenv.hostPlatform.isDarwin then
+  callPackage ./darwin.nix {
+    inherit
+      stdenv
+      pname
+      commonMeta
+      version
+      ;
+  }
+else
+  callPackage ./linux.nix { inherit pname commonMeta version; }
