From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dingtalk: init at 7.6.15.4102301
Date: Sun, 10 Nov 2024 06:38:37 +0000
Message-ID: <354928.patch.f4a94cd4b87a@nixpkgs.nixlore.dev>
In-Reply-To: <354928@nixpkgs.nixlore.dev>
References: <354928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354928/commits/f4a94cd4b87a083a19357542e7018a786a7fcf9d
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dingtalk/package.nix | 234 +++++++++++++++++++++++++++
 1 file changed, 234 insertions(+)
 create mode 100644 pkgs/by-name/di/dingtalk/package.nix

diff --git a/pkgs/by-name/di/dingtalk/package.nix b/pkgs/by-name/di/dingtalk/package.nix
new file mode 100644
index 000000000000..ef2b6d2c8902
--- /dev/null
+++ b/pkgs/by-name/di/dingtalk/package.nix
@@ -0,0 +1,234 @@
+{
+  fetchurl,
+  stdenv,
+  autoPatchelfHook,
+  makeWrapper,
+  lib,
+  makeDesktopItem,
+  copyDesktopItems,
+  # DingTalk dependencies
+  alsa-lib,
+  apr,
+  aprutil,
+  at-spi2-atk,
+  at-spi2-core,
+  cairo,
+  cups,
+  curl,
+  dbus,
+  e2fsprogs,
+  fontconfig,
+  freetype,
+  fribidi,
+  gdk-pixbuf,
+  glib,
+  gnome2,
+  gnutls,
+  graphite2,
+  gtk3,
+  harfbuzz,
+  icu63,
+  krb5,
+  libdrm,
+  libgcrypt,
+  libGLU,
+  libglvnd,
+  libidn2,
+  libinput,
+  libjpeg,
+  libpng,
+  libpsl,
+  libpulseaudio,
+  libssh2,
+  libthai,
+  libxcrypt-legacy,
+  libxkbcommon,
+  mesa,
+  mtdev,
+  nghttp2,
+  nspr,
+  nss,
+  openldap,
+  openssl_1_1,
+  pango,
+  pcre2,
+  qt5,
+  rtmpdump,
+  udev,
+  util-linux,
+  xorg,
+}:
+################################################################################
+# Mostly based on dingtalk-bin package from AUR:
+# https://aur.archlinux.org/packages/dingtalk-bin
+################################################################################
+let
+  libraries = [
+    alsa-lib
+    apr
+    aprutil
+    at-spi2-atk
+    at-spi2-core
+    cairo
+    cups
+    curl
+    dbus
+    e2fsprogs
+    fontconfig
+    freetype
+    fribidi
+    gdk-pixbuf
+    glib
+    gnome2.gtkglext
+    gnutls
+    graphite2
+    gtk3
+    harfbuzz
+    icu63
+    krb5
+    libdrm
+    libgcrypt
+    libGLU
+    libglvnd
+    libidn2
+    libinput
+    libjpeg
+    libpng
+    libpsl
+    libpulseaudio
+    libssh2
+    libthai
+    libxcrypt-legacy
+    libxkbcommon
+    mesa
+    mtdev
+    nghttp2
+    nspr
+    nss
+    openldap
+    openssl_1_1
+    pango
+    pcre2
+    qt5.qtbase
+    qt5.qtmultimedia
+    qt5.qtsvg
+    qt5.qtx11extras
+    rtmpdump
+    udev
+    util-linux
+    xorg.libICE
+    xorg.libSM
+    xorg.libX11
+    xorg.libxcb
+    xorg.libXcomposite
+    xorg.libXcursor
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXi
+    xorg.libXinerama
+    xorg.libXmu
+    xorg.libXrandr
+    xorg.libXrender
+    xorg.libXScrnSaver
+    xorg.libXt
+    xorg.libXtst
+    xorg.xcbutilimage
+    xorg.xcbutilkeysyms
+    xorg.xcbutilrenderutil
+    xorg.xcbutilwm
+  ];
+in
+stdenv.mkDerivation rec {
+  pname = "dingtalk";
+  version = "7.6.15.4102301";
+  src = fetchurl {
+    url = "https://dtapp-pub.dingtalk.com/dingtalk-desktop/xc_dingtalk_update/linux_deb/Release/com.alibabainc.dingtalk_${version}_amd64.deb";
+    hash = "sha256-DWRI6y5eXRuAHe90Pm6VK44+tuBxbNLqUmv9OiK8Fm0=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+    qt5.wrapQtAppsHook
+    copyDesktopItems
+  ];
+  buildInputs = libraries;
+
+  # We will append QT wrapper args to our own wrapper
+  dontWrapQtApps = true;
+
+  unpackPhase = ''
+    runHook preUnpack
+
+    ar x $src
+    tar xf data.tar.xz
+
+    mv opt/apps/com.alibabainc.dingtalk/files/version version
+    mv opt/apps/com.alibabainc.dingtalk/files/*-Release.* release
+
+    # Cleanup
+    rm -f release/{*.a,*.la,*.prl,dingtalk_crash_report,dingtalk_updater,libapr*,libcrypto.so.*,libcurl.so.*}
+    rm -f release/{libdouble-conversion.so.*,libEGL*,libfontconfig*,libfreetype*,libfribidi*,libgbm.*,libgdk*,libGLES*}
+    rm -f release/{libgtk*,libgtk-x11-2.0.so.*,libharfbuzz*,libicu*,libidn2*,libjpeg*,libm.so.*,libnghttp2*}
+    rm -f release/{libpango-1.0.*,libpangocairo-1.0.*,libpangoft2-1.0.*,libpcre2*,libpng*,libpsl*,libQt5*,libssh2*}
+    rm -f release/{libssl.*,libstdc++.so.6,libstdc++*,libunistring*,libvk*,libvulkan*,libxcb*,libz*}
+    rm -rf release/{engines-1_1,imageformats,platform*,swiftshader,xcbglintegrations}
+    rm -rf release/Resources/{i18n/tool/*.exe,qss/mac}
+
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 version $out/version
+
+    # Move libraries
+    # DingTalk relies on (some of) the exact libraries it ships with
+    mv release $out/lib
+
+    # Entrypoint
+    mkdir -p $out/bin
+    makeWrapper $out/lib/com.alibabainc.dingtalk $out/bin/dingtalk \
+      "''${qtWrapperArgs[@]}" \
+      --argv0 "com.alibabainc.dingtalk" \
+      --chdir $out/lib \
+      --unset WAYLAND_DISPLAY \
+      --set QT_QPA_PLATFORM "xcb" \
+      --set QT_AUTO_SCREEN_SCALE_FACTOR 1 \
+      --prefix LD_PRELOAD : "$out/lib/libcef.so" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath libraries}"
+
+    # App Menu
+    install -Dm644 $out/lib/Resources/image/common/about/logo.png $out/share/pixmaps/dingtalk.png
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "dingtalk";
+      desktopName = "Dingtalk";
+      genericName = "dingtalk";
+      categories = [ "Chat" ];
+      exec = "dingtalk %u";
+      icon = "dingtalk";
+      keywords = [ "dingtalk" ];
+      mimeTypes = [ "x-scheme-handler/dingtalk" ];
+      extraConfig = {
+        "Name[zh_CN]" = "钉钉";
+        "Name[zh_TW]" = "钉钉";
+      };
+    })
+  ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "Enterprise communication and collaboration platform developed by Alibaba Group";
+    homepage = "https://www.dingtalk.com/";
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.unfreeRedistributable;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
