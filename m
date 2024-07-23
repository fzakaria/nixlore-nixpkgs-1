From: "Bu Kun" <65808665+pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpsoffice-365: init at 12.8.2.17001
Date: Tue, 23 Jul 2024 01:20:05 +0000
Message-ID: <329296.patch.715e558c85fd@nixpkgs.nixlore.dev>
In-Reply-To: <329296@nixpkgs.nixlore.dev>
References: <329296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329296/commits/715e558c85fda8a43e59a36d33080b1beded6cf2
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wpsoffice-365/package.nix | 169 ++++++++++++++++++++++
 pkgs/by-name/wp/wpsoffice-365/sources.nix |   9 ++
 pkgs/by-name/wp/wpsoffice-365/update.sh   |  21 +++
 3 files changed, 199 insertions(+)
 create mode 100644 pkgs/by-name/wp/wpsoffice-365/package.nix
 create mode 100644 pkgs/by-name/wp/wpsoffice-365/sources.nix
 create mode 100644 pkgs/by-name/wp/wpsoffice-365/update.sh

diff --git a/pkgs/by-name/wp/wpsoffice-365/package.nix b/pkgs/by-name/wp/wpsoffice-365/package.nix
new file mode 100644
index 000000000000..61ce48410fcb
--- /dev/null
+++ b/pkgs/by-name/wp/wpsoffice-365/package.nix
@@ -0,0 +1,169 @@
+{
+  lib,
+  stdenv,
+  dpkg,
+  autoPatchelfHook,
+  alsa-lib,
+  fetchurl,
+  at-spi2-core,
+  libtool,
+  libxkbcommon,
+  nspr,
+  mesa,
+  libtiff,
+  udev,
+  gtk3,
+  libsForQt5,
+  xorg,
+  cups,
+  pango,
+  libjpeg,
+  gtk2,
+  gdk-pixbuf,
+  libpulseaudio,
+  libbsd,
+  libusb1,
+  libmysqlclient,
+  llvmPackages,
+  dbus,
+  gcc-unwrapped,
+  freetype,
+  makeWrapper,
+  oemIniFilePath ? "",
+}:
+let
+  sources = import ./sources.nix;
+in
+stdenv.mkDerivation rec {
+  pname = "wpsoffice-365";
+  version = sources.version;
+
+  src =
+    {
+      x86_64-linux = fetchurl {
+        url = sources.amd64_url;
+        hash = sources.amd64_hash;
+      };
+      aarch64-linux = fetchurl {
+        url = sources.arm64_url;
+        hash = sources.arm64_hash;
+      };
+    }
+    .${stdenv.system} or (throw "${pname}-${version}: ${stdenv.system} is unsupported.");
+
+  unpackCmd = "dpkg -x $src .";
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-core
+    libtool
+    libjpeg
+    libxkbcommon
+    nspr
+    mesa
+    libtiff
+    udev
+    gtk3
+    libsForQt5.qt5.qtbase
+    xorg.libXdamage
+    xorg.libXtst
+    xorg.libXv
+    gtk2
+    gdk-pixbuf
+    libpulseaudio
+    xorg.libXScrnSaver
+    xorg.libXxf86vm
+    libbsd
+    libusb1
+    libmysqlclient
+    llvmPackages.openmp
+    dbus
+    libsForQt5.fcitx5-qt
+  ];
+
+  dontWrapQtApps = true;
+
+  runtimeDependencies = map lib.getLib [
+    cups
+    pango
+    freetype
+    gcc-unwrapped.lib
+  ];
+
+  autoPatchelfIgnoreMissingDeps = [
+    # distribution is missing libkappessframework.so
+    "libkappessframework.so"
+    # qt4 support is deprecated
+    "libQtCore.so.4"
+    "libQtNetwork.so.4"
+    "libQtXml.so.4"
+    # file manager integration. Not needed
+    "libnautilus-extension.so.1"
+    "libcaja-extension.so.1"
+    "libpeony.so.3"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    prefix=$out/opt/kingsoft/wps-office
+    mkdir -p $out
+    cp -r opt $out
+    cp -r usr/* $out
+    for i in wps wpp et wpspdf; do
+      substituteInPlace $out/bin/$i \
+        --replace /opt/kingsoft/wps-office $prefix
+    done
+    for i in $out/share/applications/*;do
+      substituteInPlace $i \
+        --replace /usr/bin $out/bin
+    done
+    # custom oem.ini if needed. Suitable for enterprise users
+    if [ ! -z "${oemIniFilePath}" ]; then
+      ln -sf "${oemIniFilePath}" $out/opt/kingsoft/wps-office/office6/cfgs/oem.ini
+      ln -sf "${oemIniFilePath}" $out/opt/kingsoft/wps-office/office6/wtool/oem.ini
+    fi
+    # need system freetype and gcc lib to run properly
+    for i in wps wpp et wpspdf wpsoffice; do
+      wrapProgram $out/opt/kingsoft/wps-office/office6/$i \
+        --set LD_PRELOAD "${freetype}/lib/libfreetype.so" \
+        --set LD_LIBRARY_PATH "${lib.makeLibraryPath [ gcc-unwrapped.lib ]}"
+    done
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    # The following libraries need libtiff.so.5, but nixpkgs provides libtiff.so.6
+    patchelf --replace-needed libtiff.so.5 libtiff.so $out/opt/kingsoft/wps-office/office6/{libpdfmain.so,libqpdfpaint.so,qt/plugins/imageformats/libqtiff.so,addons/pdfbatchcompression/libpdfbatchcompressionapp.so}
+    patchelf --replace-needed libtiff.so.5 libtiff.so $out/opt/kingsoft/wps-office/office6/addons/ksplitmerge/libksplitmergeapp.so
+    patchelf --add-needed libtiff.so $out/opt/kingsoft/wps-office/office6/libwpsmain.so
+    # Fix: Wrong JPEG library version: library is 62, caller expects 80
+    patchelf --add-needed libjpeg.so $out/opt/kingsoft/wps-office/office6/libwpsmain.so
+    # dlopen dependency
+    patchelf --add-needed libudev.so.1 $out/opt/kingsoft/wps-office/office6/addons/cef/libcef.so
+    patchelf --replace-needed libmysqlclient.so.18 libmysqlclient.so $out/opt/kingsoft/wps-office/office6/libFontWatermark.so
+    patchelf --add-rpath "${libmysqlclient}/lib/mariadb" $out/opt/kingsoft/wps-office/office6/libFontWatermark.so
+    patchelf --replace-needed libFcitxQt5DBusAddons.so.1 libFcitx5Qt5DBusAddons.so.1 $out/opt/xiezuo/resources/qt-tools/platforminputcontexts/libfcitxplatforminputcontextplugin.so
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    description = "Office suite, formerly Kingsoft Office";
+    homepage = "https://365.wps.cn";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    hydraPlatforms = [ ];
+    license = licenses.unfreeRedistributable;
+    maintainers = with maintainers; [ pokon548 ];
+  };
+}
diff --git a/pkgs/by-name/wp/wpsoffice-365/sources.nix b/pkgs/by-name/wp/wpsoffice-365/sources.nix
new file mode 100644
index 000000000000..b9f48c331596
--- /dev/null
+++ b/pkgs/by-name/wp/wpsoffice-365/sources.nix
@@ -0,0 +1,9 @@
+# Generated by ./update.sh - do not update manually!
+# Last updated: 2024-07-23
+{
+  version = "12.8.2.17001";
+  arm64_url = "https://ks3.wpsplus.wpscdn.cn/img/wps-office_12.8.2.17001.AK.preload.sw._integration_xiezuo4.25.0_arm64.deb";
+  amd64_url = "https://ks3.wpsplus.wpscdn.cn/img/wps-office_12.8.2.17001.AK.preload.sw._integration_xiezuo4.25.0_amd64.deb";
+  arm64_hash = "sha256-31uHrQe5yWWoMEf91lmalbd0k/a5mcGw1xvC/qj6SwE=";
+  amd64_hash = "sha256-BxEApmA8OPijaXC4WvqLItlj06R2F6NlwcNKf57ETic=";
+}
diff --git a/pkgs/by-name/wp/wpsoffice-365/update.sh b/pkgs/by-name/wp/wpsoffice-365/update.sh
new file mode 100644
index 000000000000..efb2a07206a4
--- /dev/null
+++ b/pkgs/by-name/wp/wpsoffice-365/update.sh
@@ -0,0 +1,21 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash --pure --keep GITHUB_TOKEN -p nix curl cacert nix-prefetch-git jq
+
+download_json=$(curl 'https://plus.wps.cn/ops/opsd/api/v2/policy' --compressed -X POST -H 'User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:127.0) Gecko/20100101 Firefox/127.0' -H 'Accept: application/json' -H 'Accept-Language: en-US,en;q=0.5' -H 'Accept-Encoding: gzip, deflate, br, zstd' -H 'Content-Type: application/json;charset=utf-8' -H 'Origin: https://365.wps.cn' -H 'DNT: 1' -H 'Connection: keep-alive' -H 'Referer: https://365.wps.cn/' -H 'Sec-Fetch-Dest: empty' -H 'Sec-Fetch-Mode: cors' -H 'Sec-Fetch-Site: same-site' -H 'TE: trailers' --data-raw '{"entity_param":[{"window_key":"wps365_download_pc_muti"}]}')
+arm64_url=$(echo $download_json | jq '.windows[0].data[3].value | fromjson | .[5].links[0].packageList[0].link' | sed 's/"//g')
+amd64_url=$(echo $download_json | jq '.windows[0].data[3].value | fromjson | .[5].links[1].packageList[0].link' | sed 's/"//g')
+version=$(echo $amd64_url | awk -F'[_]' '{print $2}' | awk -F'[AK]' '{print $1}' | sed -E 's/(.*)./\1/')
+arm64_hash=$(nix hash to-sri --type sha256 "$(nix-prefetch-url $arm64_url)")
+amd64_hash=$(nix hash to-sri --type sha256 "$(nix-prefetch-url $amd64_url)")
+
+cat > sources.nix <<EOF
+# Generated by ./update.sh - do not update manually!
+# Last updated: $(date +%F)
+{
+  version = "$version";
+  arm64_url = "$arm64_url";
+  amd64_url = "$amd64_url";
+  arm64_hash = "$arm64_hash";
+  amd64_hash = "$amd64_hash";
+}
+EOF
