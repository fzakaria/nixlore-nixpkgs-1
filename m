From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfsam-basic: fix
Date: Fri, 04 Jul 2025 05:38:17 +0000
Message-ID: <422289.patch.9b1bb7c00a5f@nixpkgs.nixlore.dev>
In-Reply-To: <422289@nixpkgs.nixlore.dev>
References: <422289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422289/commits/9b1bb7c00a5f99265e29da4762d8c118de1be350
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/pdfsam-basic/default.nix             | 101 ++++++++++++------
 pkgs/top-level/all-packages.nix               |   4 +-
 2 files changed, 68 insertions(+), 37 deletions(-)

diff --git a/pkgs/applications/misc/pdfsam-basic/default.nix b/pkgs/applications/misc/pdfsam-basic/default.nix
index 8276f0cb2993..f2467b652603 100644
--- a/pkgs/applications/misc/pdfsam-basic/default.nix
+++ b/pkgs/applications/misc/pdfsam-basic/default.nix
@@ -1,65 +1,98 @@
 {
   lib,
   stdenv,
-  makeDesktopItem,
   fetchurl,
-  jdk21,
+  dpkg,
   wrapGAppsHook3,
-  glib,
+  desktop-file-utils,
+  temurin-jre-bin-21, # use jdk21 will cause java.lang.NoSuchMethodError: 'javafx.application.Platform$Preferences javafx.application.Platform.getPreferences()'
+  javaPackages,
+  xorg,
+  gtk3,
+  libGL,
+  alsa-lib,
   nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pdfsam-basic";
   version = "5.3.1";
 
   src = fetchurl {
-    url = "https://github.com/torakiki/pdfsam/releases/download/v${version}/pdfsam-basic_${version}-1_amd64.deb";
+    url = "https://github.com/torakiki/pdfsam/releases/download/v${finalAttrs.version}/pdfsam-basic_${finalAttrs.version}-1_amd64.deb";
     hash = "sha256-Fhj/MJnnm8nsuJmSb6PigJT6Qm+CkGg8lV0NaUMfur0=";
   };
 
-  unpackPhase = ''
-    ar vx ${src}
-    tar xvf data.tar.gz
-  '';
+  nativeBuildInputs = [
+    dpkg
+    wrapGAppsHook3
+    desktop-file-utils
+  ];
 
-  nativeBuildInputs = [ wrapGAppsHook3 ];
-  buildInputs = [ glib ];
+  installPhase = ''
+    runHook preInstall
 
-  preFixup = ''
-    gappsWrapperArgs+=(--set JAVA_HOME "${jdk21}" --set PDFSAM_JAVA_PATH "${jdk21}")
-  '';
+    desktop-file-edit usr/share/applications/pdfsam-basic.desktop \
+      --set-key="Exec" --set-value="pdfsam-basic %F" \
+      --set-key="Path" --set-value="$out/share/pdfsam-basic" \
+      --set-icon="pdfsam-basic"
+    mkdir $out
+    cp -r usr/share $out/share
+    mkdir $out/share/pdfsam-basic
+    cp -r opt/pdfsam-basic/lib $out/share/pdfsam-basic/lib
+    install -Dm0644 opt/pdfsam-basic/splash.png $out/share/pdfsam-basic/splash.png
+    install -Dm0644 opt/pdfsam-basic/icon.svg $out/share/icons/hicolor/scalable/apps/pdfsam-basic.svg
+    mkdir $out/bin
+    makeWrapper ${temurin-jre-bin-21}/bin/java $out/bin/pdfsam-basic \
+      "''${gappsWrapperArgs[@]}" \
+      --set JAVA_HOME ${temurin-jre-bin-21} \
+      --set PDFSAM_JAVA_PATH ${temurin-jre-bin-21} \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          javaPackages.openjfx21
+          xorg.libXxf86vm
+          xorg.libXtst
+          gtk3
+          libGL
+          alsa-lib
+        ]
+      } \
+      --add-flags ${
+        lib.escapeShellArg (
+          lib.escapeShellArgs [
+            "--enable-preview"
+            "--module-path"
+            "${placeholder "out"}/share/pdfsam-basic/lib"
+            "--module"
+            "org.pdfsam.basic/org.pdfsam.basic.App"
+            "-Xmx512M"
+            "-splash:${placeholder "out"}/share/pdfsam-basic/splash.png"
+            "-Dapp.name=\"pdfsam-basic\""
+            "-Dapp.pid=\"$$\""
+            "-Dapp.home=\"${placeholder "out"}/share/pdfsam-basic\""
+            "-Dbasedir=\"${placeholder "out"}/share/pdfsam-basic\""
+            "-Dprism.lcdtext=false"
+          ]
+        )
+      }
 
-  installPhase = ''
-    cp -R opt/pdfsam-basic/ $out/
-    mkdir -p "$out"/share/icons
-    cp --recursive ${desktopItem}/share/applications $out/share
-    cp $out/icon.svg "$out"/share/icons/pdfsam-basic.svg
+    runHook postInstall
   '';
 
-  desktopItem = makeDesktopItem {
-    name = pname;
-    exec = pname;
-    icon = pname;
-    comment = meta.description;
-    desktopName = "PDFsam Basic";
-    genericName = "PDF Split and Merge";
-    mimeTypes = [ "application/pdf" ];
-    categories = [ "Office" ];
-  };
+  dontWrapGApps = true;
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/torakiki/pdfsam";
     description = "Multi-platform software designed to extract pages, split, merge, mix and rotate PDF files";
     mainProgram = "pdfsam-basic";
-    sourceProvenance = with sourceTypes; [
+    sourceProvenance = with lib.sourceTypes; [
       binaryBytecode
       binaryNativeCode
     ];
-    license = licenses.agpl3Plus;
+    license = lib.licenses.agpl3Plus;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ _1000101 ];
+    maintainers = with lib.maintainers; [ _1000101 ];
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 970167f0b016..ae4fbeac6093 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13298,9 +13298,7 @@ with pkgs;
     lua = lua5;
   };
 
-  pdfsam-basic = callPackage ../applications/misc/pdfsam-basic {
-    jdk21 = openjdk21.override { enableJavaFX = true; };
-  };
+  pdfsam-basic = callPackage ../applications/misc/pdfsam-basic { };
 
   mupdf-headless = mupdf.override {
     enableX11 = false;
