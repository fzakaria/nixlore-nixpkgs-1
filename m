From: "Bu Kun" <65808665+pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpsoffice-cn-365: init at 12.8.2.16969
Date: Sun, 09 Jun 2024 14:38:21 +0000
Message-ID: <318537.patch.45dd77ed59a1@nixpkgs.nixlore.dev>
In-Reply-To: <318537@nixpkgs.nixlore.dev>
References: <318537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318537/commits/45dd77ed59a1fb31813c8f46e963d2e28f002f3d
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/office/wpsoffice/default.nix | 115 +++++++++++++++---
 .../applications/office/wpsoffice/sources.nix |   7 ++
 pkgs/applications/office/wpsoffice/update.sh  |  16 +++
 pkgs/top-level/all-packages.nix               |   4 +
 4 files changed, 123 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/applications/office/wpsoffice/sources.nix
 create mode 100644 pkgs/applications/office/wpsoffice/update.sh

diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
index a9bb14d1b4e2..9f9592700b83 100644
--- a/pkgs/applications/office/wpsoffice/default.nix
+++ b/pkgs/applications/office/wpsoffice/default.nix
@@ -3,6 +3,7 @@
 , dpkg
 , autoPatchelfHook
 , alsa-lib
+, fetchurl
 , at-spi2-core
 , libtool
 , libxkbcommon
@@ -20,17 +21,36 @@
 , coreutils
 , cacert
 , libjpeg
+, gtk2
+, gdk-pixbuf
+, libpulseaudio
+, libbsd
+, libusb1
+, libmysqlclient
+, llvmPackages
+, dbus
+, gcc-unwrapped
+, libsForQt5
+, freetype
+, makeWrapper
 , useChineseVersion ? false
+, use365Version ? false
+, oemIniFilePath ? ""
 }:
 let
-  pkgVersion = "11.1.0.11719";
+  sources = import ./sources.nix;
+  pkgVersion = if (useChineseVersion && use365Version) then sources.version else "11.1.0.11719";
   url =
-    if useChineseVersion then
+    if (useChineseVersion && use365Version) then
+      sources.url
+    else if (useChineseVersion && !use365Version) then
       "https://wps-linux-personal.wpscdn.cn/wps/download/ep/Linux2019/${lib.last (lib.splitVersion pkgVersion)}/wps-office_${pkgVersion}_amd64.deb"
     else
       "https://wdl1.pcfg.cache.wpscdn.com/wpsdl/wpsoffice/download/linux/${lib.last (lib.splitVersion pkgVersion)}/wps-office_${pkgVersion}.XA_amd64.deb";
   hash =
-    if useChineseVersion then
+    if (useChineseVersion && use365Version) then
+      sources.hash
+    else if (useChineseVersion && !use365Version) then
       "sha256-LgE5du2ZnMsAqgoQkY63HWyWYA5TLS5I8ArRYrpxffs="
     else
       "sha256-6fXzHSMzZDGuBubOXsHA0YEUGKcy5QIPg3noyxUbdjA=";
@@ -41,25 +61,33 @@ stdenv.mkDerivation rec {
   pname = "wpsoffice";
   version = pkgVersion;
 
-  src = runCommandLocal (if useChineseVersion then "wps-office_${version}_amd64.deb" else "wps-office_${version}.XA_amd64.deb")
-    {
-      outputHashMode = "recursive";
-      outputHashAlgo = "sha256";
-      outputHash = hash;
+  src =
+    if (useChineseVersion && use365Version) then
+      fetchurl { inherit url hash; }
+    else
+      runCommandLocal
+        (if useChineseVersion then
+          "wps-office_${version}_amd64.deb"
+        else
+          "wps-office_${version}.XA_amd64.deb")
+        {
+          outputHashMode = "recursive";
+          outputHashAlgo = "sha256";
+          outputHash = hash;
 
-      nativeBuildInputs = [ curl coreutils ];
+          nativeBuildInputs = [ curl coreutils ];
 
-      impureEnvVars = lib.fetchers.proxyImpureEnvVars;
-      SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-    } ''
-    timestamp10=$(date '+%s')
-    md5hash=($(echo -n "${securityKey}${uri}$timestamp10" | md5sum))
+          impureEnvVars = lib.fetchers.proxyImpureEnvVars;
+          SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+        } ''
+        timestamp10=$(date '+%s')
+        md5hash=($(echo -n "${securityKey}${uri}$timestamp10" | md5sum))
 
-    curl \
-    --retry 3 --retry-delay 3 \
-    "${url}?t=$timestamp10&k=$md5hash" \
-    > $out
-  '';
+        curl \
+        --retry 3 --retry-delay 3 \
+        "${url}?t=$timestamp10&k=$md5hash" \
+        > $out
+      '';
 
   unpackCmd = "dpkg -x $src .";
   sourceRoot = ".";
@@ -67,6 +95,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     dpkg
     autoPatchelfHook
+    makeWrapper
   ];
 
   buildInputs = [
@@ -84,6 +113,18 @@ stdenv.mkDerivation rec {
     xorg.libXdamage
     xorg.libXtst
     xorg.libXv
+
+    # dependencies for 365 version
+    gtk2
+    gdk-pixbuf
+    libpulseaudio
+    xorg.libXScrnSaver
+    libbsd
+    libusb1
+    libmysqlclient
+    llvmPackages.openmp
+    dbus
+    libsForQt5.fcitx5-qt
   ];
 
   dontWrapQtApps = true;
@@ -91,6 +132,10 @@ stdenv.mkDerivation rec {
   runtimeDependencies = map lib.getLib [
     cups
     pango
+
+    # dependencies for 365 version
+    freetype
+    gcc-unwrapped.lib
   ];
 
   autoPatchelfIgnoreMissingDeps = [
@@ -100,6 +145,10 @@ stdenv.mkDerivation rec {
     "libQtCore.so.4"
     "libQtNetwork.so.4"
     "libQtXml.so.4"
+    # WPS 365 specific: file manager integration. Not needed
+    "libnautilus-extension.so.1"
+    "libcaja-extension.so.1"
+    "libpeony.so.3"
   ];
 
   installPhase = ''
@@ -116,19 +165,47 @@ stdenv.mkDerivation rec {
       substituteInPlace $i \
         --replace /usr/bin $out/bin
     done
+    # WPS 365 specific
+    if [ -f $out/opt/xiezuo/xiezuo ]; then
+      # custom oem.ini if needed. Suitable for enterprise users
+      if [ ! -z "${oemIniFilePath}" ]; then
+        ln -sf "${oemIniFilePath}" $out/opt/kingsoft/wps-office/office6/cfgs/oem.ini
+        ln -sf "${oemIniFilePath}" $out/opt/kingsoft/wps-office/office6/wtool/oem.ini
+      fi
+      # need system freetype and gcc lib to run properly
+      for i in wps wpp et wpspdf wpsoffice; do
+        wrapProgram $out/opt/kingsoft/wps-office/office6/$i \
+          --set LD_PRELOAD "${freetype}/lib/libfreetype.so" \
+          --set LD_LIBRARY_PATH "${lib.makeLibraryPath ([ gcc-unwrapped.lib ])}"
+      done
+    fi
     runHook postInstall
   '';
 
   preFixup = ''
     # The following libraries need libtiff.so.5, but nixpkgs provides libtiff.so.6
     patchelf --replace-needed libtiff.so.5 libtiff.so $out/opt/kingsoft/wps-office/office6/{libpdfmain.so,libqpdfpaint.so,qt/plugins/imageformats/libqtiff.so,addons/pdfbatchcompression/libpdfbatchcompressionapp.so}
+    if [ -f $out/opt/kingsoft/wps-office/office6/addons/ksplitmerge/libksplitmergeapp.so ]; then
+      patchelf --replace-needed libtiff.so.5 libtiff.so $out/opt/kingsoft/wps-office/office6/addons/ksplitmerge/libksplitmergeapp.so
+    fi
     patchelf --add-needed libtiff.so $out/opt/kingsoft/wps-office/office6/libwpsmain.so
     # Fix: Wrong JPEG library version: library is 62, caller expects 80
     patchelf --add-needed libjpeg.so $out/opt/kingsoft/wps-office/office6/libwpsmain.so
     # dlopen dependency
     patchelf --add-needed libudev.so.1 $out/opt/kingsoft/wps-office/office6/addons/cef/libcef.so
+    # WPS 365 specific: need libmysqlclient.so.18, but nixpkgs does not provide this
+    if [ -f $out/opt/kingsoft/wps-office/office6/libFontWatermark.so ]; then
+      patchelf --replace-needed libmysqlclient.so.18 libmysqlclient.so $out/opt/kingsoft/wps-office/office6/libFontWatermark.so
+      patchelf --add-rpath "${libmysqlclient}/lib/mariadb" $out/opt/kingsoft/wps-office/office6/libFontWatermark.so
+    fi
+    # WPS 365 specific: need libFcitxQt5DBusAddons.so.1, but nixpkgs does not provide this
+    if [ -f $out/opt/xiezuo/resources/qt-tools/platforminputcontexts/libfcitxplatforminputcontextplugin.so ]; then
+      patchelf --replace-needed libFcitxQt5DBusAddons.so.1 libFcitx5Qt5DBusAddons.so.1 $out/opt/xiezuo/resources/qt-tools/platforminputcontexts/libfcitxplatforminputcontextplugin.so
+    fi
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = with lib; {
     description = "Office suite, formerly Kingsoft Office";
     homepage = "https://www.wps.com";
diff --git a/pkgs/applications/office/wpsoffice/sources.nix b/pkgs/applications/office/wpsoffice/sources.nix
new file mode 100644
index 000000000000..4acb983ff607
--- /dev/null
+++ b/pkgs/applications/office/wpsoffice/sources.nix
@@ -0,0 +1,7 @@
+# Generated by ./update.sh - do not update manually!
+# Last updated: 2024-06-10
+{
+  version = "12.8.2.16969";
+  url = "https://ks3.wpsplus.wpscdn.cn/img/WPS365_office12.8.2.16969_integration_xiezuo4.23.0_amd64.deb";
+  hash = "sha256-zuWN/YZ+37sFd1MzVO7gwZXb6GL7VYMihK25xxxvps8=";
+}
diff --git a/pkgs/applications/office/wpsoffice/update.sh b/pkgs/applications/office/wpsoffice/update.sh
new file mode 100644
index 000000000000..f5390ce86058
--- /dev/null
+++ b/pkgs/applications/office/wpsoffice/update.sh
@@ -0,0 +1,16 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash --pure --keep GITHUB_TOKEN -p nix curl cacert nix-prefetch-git jq
+
+url=$(curl 'https://plus.wps.cn/ops/opsd/api/v2/policy' --compressed -X POST -H 'Accept: application/json' -H 'Content-Type: application/json;charset=utf-8' --data-raw '{"entity_param":[{"window_key":"wps365_download_pc_muti"}]}' | jq '.windows[0].data[3].value | fromjson | .[4].links[1].link' | sed 's/"//g')
+version=$(echo $url | awk -F'[_]' '{print $2}' | sed 's/office//g')
+hash=$(nix hash to-sri --type sha256 "$(nix-prefetch-url $url)")
+
+cat > sources.nix <<EOF
+# Generated by ./update.sh - do not update manually!
+# Last updated: $(date +%F)
+{
+  version = "$version";
+  url = "$url";
+  hash = "$hash";
+}
+EOF
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5bab9b00055c..e49e2b674cb7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35474,6 +35474,10 @@ with pkgs;
   wpsoffice-cn = libsForQt5.callPackage ../applications/office/wpsoffice {
     useChineseVersion = true;
   };
+  wpsoffice-cn-365 = libsForQt5.callPackage ../applications/office/wpsoffice {
+    useChineseVersion = true;
+    use365Version = true;
+  };
 
   wrapFirefox = callPackage ../applications/networking/browsers/firefox/wrapper.nix { };
 
