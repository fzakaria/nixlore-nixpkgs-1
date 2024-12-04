From: "Lucien Zimmermann" <lucien.zimmermann@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-toolbox: support aarch64-darwin and aarch64-linux
Date: Wed, 04 Dec 2024 15:56:01 +0000
Message-ID: <361800.patch.d18b3b6adc8b@nixpkgs.nixlore.dev>
In-Reply-To: <361800@nixpkgs.nixlore.dev>
References: <361800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361800/commits/d18b3b6adc8b6875deedfa983af4875cb4879b26
X-GitHub-Login: lpzimmermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jetbrains-toolbox/package.nix | 71 ++++++++++++++-----
 1 file changed, 54 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/je/jetbrains-toolbox/package.nix b/pkgs/by-name/je/jetbrains-toolbox/package.nix
index 2a66577c476b..bea859c9281f 100644
--- a/pkgs/by-name/je/jetbrains-toolbox/package.nix
+++ b/pkgs/by-name/je/jetbrains-toolbox/package.nix
@@ -1,5 +1,6 @@
 { stdenv
 , lib
+, fetchurl
 , fetchzip
 , copyDesktopItems
 , makeWrapper
@@ -8,16 +9,32 @@
 , icu
 , genericUpdater
 , writeShellScript
+, undmg
+, unzip
 }:
 let
   pname = "jetbrains-toolbox";
   version = "2.5.1.34629";
 
-  src = fetchzip {
-    url = "https://download.jetbrains.com/toolbox/jetbrains-toolbox-${version}.tar.gz";
-    hash = "sha256-YaMlvgktoa738grHarJX2Uh5PZ7qHuASyJBcUhMssEI=";
-    stripRoot = false;
-  };
+  src =
+    if stdenv.system == "x86_64-linux" then (
+      fetchzip {
+        url = "https://download.jetbrains.com/toolbox/jetbrains-toolbox-${version}.tar.gz";
+        hash = "sha256-YaMlvgktoa738grHarJX2Uh5PZ7qHuASyJBcUhMssEI=";
+        stripRoot = false;
+      })
+    else if stdenv.system == "aarch64-linux" then (
+      fetchzip {
+        url = "https://download.jetbrains.com/toolbox/jetbrains-toolbox-${version}-arm64.tar.gz";
+        hash = "sha256-rTGzSmbm7WyKAls6Len2C27JJssGR7vZooy2qq6ZE/o=";
+        stripRoot = false;
+      })
+    else if stdenv.system == "aarch64-darwin" then (
+      fetchurl {
+        url = "https://download.jetbrains.com/toolbox/jetbrains-toolbox-${version}-arm64.dmg";
+        hash = "sha256-x5/Qeg/Ih0JDMvxI+TOk4wg6Y3xNR8x4NVoq8OXvdiE=";
+      })
+    else throw "Unsupported platform";
 
   appimageContents = runCommand "${pname}-extracted"
     {
@@ -38,24 +55,40 @@ let
     inherit pname version;
     src = appimageContents;
   };
+
+  darwinappname = "JetBrains Toolbox";
 in
 stdenv.mkDerivation {
-  inherit pname version src appimage;
+  inherit pname version src;
+
+  nativeBuildInputs =
+    [ makeWrapper ]
+    ++ lib.optionals stdenv.isLinux [ copyDesktopItems ]
+    ++ lib.optionals stdenv.isDarwin [ undmg unzip ];
 
-  nativeBuildInputs = [ makeWrapper copyDesktopItems ];
+  sourceRoot = lib.optionalString stdenv.isDarwin "${darwinappname}.app";
 
-  installPhase = ''
-    runHook preInstall
+  installPhase =
+    if stdenv.isLinux then ''
+      runHook preInstall
 
-    install -Dm644 ${appimageContents}/.DirIcon $out/share/icons/hicolor/scalable/apps/jetbrains-toolbox.svg
-    makeWrapper ${appimage}/bin/jetbrains-toolbox $out/bin/jetbrains-toolbox \
-      --append-flags "--update-failed" \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [icu]}
+      install -Dm644 ${appimageContents}/.DirIcon $out/share/icons/hicolor/scalable/apps/jetbrains-toolbox.svg
+      makeWrapper ${appimage}/bin/jetbrains-toolbox $out/bin/jetbrains-toolbox \
+        --append-flags "--update-failed" \
+        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [icu]}
 
-    runHook postInstall
-  '';
+      runHook postInstall
+    ''
+    else if stdenv.isDarwin then ''
+      runHook preInstall
+      mkdir -p $out/{Applications/'${darwinappname}.app',bin}
+      cp -R . $out/Applications/'${darwinappname}.app'
+      makeWrapper $out/Applications/'${darwinappname}.app'/Contents/MacOS/${pname} $out/bin/${pname}
+      runHook postInstall
+    ''
+    else throw "Unsupported platform";
 
-  desktopItems = [ "${appimageContents}/jetbrains-toolbox.desktop" ];
+  desktopItems = lib.optional stdenv.isLinux "${appimageContents}/jetbrains-toolbox.desktop";
 
   # Disabling the tests, this seems to be very difficult to test this app.
   doCheck = false;
@@ -72,7 +105,11 @@ stdenv.mkDerivation {
     homepage = "https://jetbrains.com/";
     license = licenses.unfree;
     maintainers = with maintainers; [ AnatolyPopov ];
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
     mainProgram = "jetbrains-toolbox";
   };
 }
