From: "Alexandros Liarokapis" <liarokapis.v@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Thu, 12 Oct 2023 02:59:19 +0000
Message-ID: <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
In-Reply-To: <260580@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580/commits/5fcb710206d00a4c8b5cc8ce778620d30cd41832
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One important reason for the update is the end of support
for the OpenSSL-1.1 package.

This is very large update and among other things, Viber has switched
to Qt6 which brings its own dependency issues.

Some notes regarding the implementation:

- Instead of manually patching the RUNPATH, we use AutoPatchelfHook for easier and more idiomatic handling of dependencies.
  This also helps us ensure that we handle embedded dependencies, otherwise some may be picked from the environment.

- Some manual dlopens are performed inside the bundled shared libraries, these include libudev.so, libpulse.so and libpci.so
  We add the library paths to appendRunpaths to fix this issue but not all of them may be strictly required.

- QTWebEngineCore calls GStreamer's gst_element_factory_make and then uses the result without checking for NULL first.
  The function may fail depending on the absense of specific environment variables, leading to a SEGFAULT.
  Setting GST_PLUGIN_SYSTEM_PATH to the gstreamer library bypasses this issue, but there may be other workarounds.

- I changed the desktop file to use the executable name instead of
  hard-coding the absolute path. This helps the standalone nix
  installations since it's easier to wrap using nixGL.
---
 .../instant-messengers/viber/default.nix      | 133 +++------------
 .../instant-messengers/viber/unwrapped.nix    | 152 ++++++++++++++++++
 pkgs/by-name/ts/tslib/package.nix             |   3 +-
 3 files changed, 178 insertions(+), 110 deletions(-)
 create mode 100644 pkgs/applications/networking/instant-messengers/viber/unwrapped.nix

diff --git a/pkgs/applications/networking/instant-messengers/viber/default.nix b/pkgs/applications/networking/instant-messengers/viber/default.nix
index 884bd0942db1..62840cf95ae7 100644
--- a/pkgs/applications/networking/instant-messengers/viber/default.nix
+++ b/pkgs/applications/networking/instant-messengers/viber/default.nix
@@ -1,111 +1,28 @@
-{fetchurl, lib, stdenv, dpkg, makeWrapper,
- alsa-lib, cups, curl, dbus, expat, fontconfig, freetype, glib, gst_all_1,
- harfbuzz, libcap, libGL, libGLU, libpulseaudio, libxkbcommon, libxml2, libxslt,
- nspr, nss, openssl_1_1, systemd, wayland, xorg, zlib, ...
-}:
-
-stdenv.mkDerivation {
-  pname = "viber";
-  version = "16.1.0.37";
-
-  src = fetchurl {
-    # Official link: https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb
-    url = "https://web.archive.org/web/20211119123858/https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";
-    sha256 = "sha256-hOz+EQc2OOlLTPa2kOefPJMUyWvSvrgqgPgBKjWE3p8=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ dpkg ];
-
-  dontUnpack = true;
-
-  libPath = lib.makeLibraryPath [
-      alsa-lib
-      cups
-      curl
-      dbus
-      expat
-      fontconfig
-      freetype
-      glib
-      gst_all_1.gst-plugins-base
-      gst_all_1.gstreamer
-      harfbuzz
-      libcap
-      libGLU libGL
-      libpulseaudio
-      libxkbcommon
-      libxml2
-      libxslt
-      nspr
-      nss
-      openssl_1_1
-      stdenv.cc.cc
-      systemd
-      wayland
-      zlib
-
-      xorg.libICE
-      xorg.libSM
-      xorg.libX11
-      xorg.libxcb
-      xorg.libXcomposite
-      xorg.libXcursor
-      xorg.libXdamage
-      xorg.libXext
-      xorg.libXfixes
-      xorg.libXi
-      xorg.libXrandr
-      xorg.libXrender
-      xorg.libXScrnSaver
-      xorg.libXtst
-      xorg.xcbutilimage
-      xorg.xcbutilkeysyms
-      xorg.xcbutilrenderutil
-      xorg.xcbutilwm
-  ]
-  ;
-
-  installPhase = ''
-    dpkg-deb -x $src $out
-    mkdir -p $out/bin
-
-    # Soothe nix-build "suspicions"
-    chmod -R g-w $out
-
-    for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* \) ); do
-      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
-      patchelf --set-rpath $libPath:$out/opt/viber/lib $file || true
-    done
-
-    # qt.conf is not working, so override everything using environment variables
-    wrapProgram $out/opt/viber/Viber \
-      --set QT_QPA_PLATFORM "xcb" \
-      --set QT_PLUGIN_PATH "$out/opt/viber/plugins" \
-      --set QT_XKB_CONFIG_ROOT "${xorg.xkeyboardconfig}/share/X11/xkb" \
-      --set QTCOMPOSE "${xorg.libX11.out}/share/X11/locale" \
-      --set QML2_IMPORT_PATH "$out/opt/viber/qml"
-    ln -s $out/opt/viber/Viber $out/bin/viber
-
-    mv $out/usr/share $out/share
-    rm -rf $out/usr
-
-    # Fix the desktop link
-    substituteInPlace $out/share/applications/viber.desktop \
-      --replace /opt/viber/Viber $out/opt/viber/Viber \
-      --replace /usr/share/ $out/share/
+{ callPackage, buildFHSEnv }:
+let
+  unwrapped = callPackage ./unwrapped.nix { };
+in
+buildFHSEnv
+{
+  inherit (unwrapped) name meta;
+
+  targetPkgs = pkgs: with pkgs;
+    [
+      unwrapped
+      # needed because of hard-coded lookup to /usr/share/X11/xkb
+      xorg.xkeyboardconfig
+      # needed because of hard-coded lookup to /usr/share/fonts
+      open-fonts
+      # needed for xdg-mime - improves startup time
+      xdg-utils
+    ];
+
+  runScript = "/bin/Viber";
+  extraInstallCommands = ''
+    mv $out/bin/${unwrapped.name} $out/bin/Viber
+    ln -s ${unwrapped}/share $out/share
   '';
-
-  dontStrip = true;
-  dontPatchELF = true;
-
-  meta = {
-    homepage = "https://www.viber.com";
-    description = "An instant messaging and Voice over IP (VoIP) app";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ jagajaga ];
+  passthru = {
+    inherit unwrapped;
   };
-
 }
diff --git a/pkgs/applications/networking/instant-messengers/viber/unwrapped.nix b/pkgs/applications/networking/instant-messengers/viber/unwrapped.nix
new file mode 100644
index 000000000000..cdd1182f2192
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/viber/unwrapped.nix
@@ -0,0 +1,152 @@
+{ lib
+, fetchurl
+, makeBinaryWrapper
+, autoPatchelfHook
+, dpkg
+, alsa-lib
+, nss
+, gst_all_1
+, stdenvNoCC
+, xorg
+, lcms
+, libwebp
+, snappy
+, gdk-pixbuf
+, libmng
+, gtk3
+, pango
+, libtiff
+, tslib
+, mtdev
+, libxslt
+, libpulseaudio
+, mesa
+, xcb-util-cursor
+, libxkbcommon
+, libglvnd
+, brotli
+, cups
+, libevent
+, fontconfig
+, freetype
+, libkrb5
+, harfbuzz
+, nspr
+, zstd
+, udev
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "viber";
+  version = "21.0.0.1";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20231030150355/https://download.cdn.viber.com/cdn/desktop/Linux/viber.deb";
+    hash = "sha256-47E6emeIYyG0jid7Oqrn2CEKtb9nQhOckFtEMBevZGA=";
+  };
+
+  # Needed due to failing libudev dlopen.
+  appendRunpaths = [
+    "${udev}/lib"
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    brotli.lib
+    cups.lib
+    libevent
+    fontconfig.lib
+    freetype
+    gtk3
+    gdk-pixbuf
+    libkrb5
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    gst_all_1.gstreamer
+    gtk3
+    harfbuzz
+    xorg.libICE
+    lcms
+    libmng
+    mtdev
+    nspr
+    nss
+    pango
+    xorg.libSM
+    snappy
+    libtiff
+    libwebp
+    xorg.xcbutilwm
+    xorg.xcbutilkeysyms
+    xorg.libxkbfile
+    xorg.libXrandr
+    libxslt
+    xorg.libXScrnSaver
+    xorg.libXtst
+    zstd
+    libxkbcommon
+    libglvnd
+    libpulseaudio
+    mesa
+    xcb-util-cursor
+    tslib
+  ];
+
+  installPhase =
+    let
+      gstreamerPluginPath = lib.makeSearchPath "lib/gstreamer-1.0/" [
+        gst_all_1.gstreamer.out
+        gst_all_1.gst-plugins-base
+        gst_all_1.gst-plugins-good
+        gst_all_1.gst-plugins-ugly
+        gst_all_1.gst-plugins-bad
+      ];
+    in
+    ''
+      dpkg-deb -x $src $out
+      mkdir -p $out/bin
+
+      # Soothe nix-build "suspicions"
+      chmod -R g-w $out
+
+      # GST_PLUGIN_SYSTEM_PATH is specified because Qt6's QGStreamerMediaPlayer calls
+      # gst_element_factory_make which in turn uses the env variable to perform the lookup.
+      # Qt6 uses the returned object without checking for NULL which will lead to a SEGFAULT.
+
+      wrapProgram $out/opt/viber/Viber \
+      --set QT_PLUGIN_PATH "$out/opt/viber/plugins" \
+      --set QML2_IMPORT_PATH "$out/opt/viber/qml" \
+      --prefix XDG_DATA_DIRS : "$out/share" \
+      --set GST_PLUGIN_SYSTEM_PATH "${gstreamerPluginPath}"
+
+      ln -s $out/opt/viber/Viber $out/bin/Viber
+
+      mv $out/usr/share $out/share
+      rm -rf $out/usr
+
+      # Fix the desktop link
+      substituteInPlace $out/share/applications/viber.desktop \
+        --replace /opt/viber/Viber Viber \
+        --replace /usr/share/ $out/share/
+    '';
+
+  preFixup = ''
+    # Ugly hack, libtiff.so.5 is not in nixpkgs. Does not seem to break anything.
+    patchelf --replace-needed libtiff.so.5 libtiff.so $out/opt/viber/plugins/imageformats/libqtiff.so
+  '';
+
+  meta = {
+    homepage = "https://www.viber.com";
+    description = "An instant messaging and Voice over IP (VoIP) app";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ jagajaga liarokapisv ];
+  };
+}
diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
index b8f6a980f108..ccbf31f2a4e6 100644
--- a/pkgs/by-name/ts/tslib/package.nix
+++ b/pkgs/by-name/ts/tslib/package.nix
@@ -1,7 +1,6 @@
 { lib, fetchFromGitHub, stdenv, cmake }:
 
 stdenv.mkDerivation rec {
-
   pname = "tslib";
   version = "1.22";
 
@@ -20,7 +19,7 @@ stdenv.mkDerivation rec {
     homepage = "http://www.tslib.org";
     description = "C library for filtering touchscreen events";
     license = lib.licenses.lgpl21;
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ liarokapisv ];
   };
 }
