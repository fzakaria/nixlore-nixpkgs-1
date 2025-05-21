From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] zotero-beta: split linux and darwin like zotero
Date: Wed, 21 May 2025 16:14:44 +0000
Message-ID: <409474.patch.d2b31552ee1d@nixpkgs.nixlore.dev>
In-Reply-To: <409474@nixpkgs.nixlore.dev>
References: <409474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409474/commits/d2b31552ee1de41a75abcccd5f6a5935c30c502e
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero-beta/darwin.nix  |  37 ++++++
 pkgs/by-name/zo/zotero-beta/linux.nix   | 157 ++++++++++++++++++++++++
 pkgs/by-name/zo/zotero-beta/package.nix | 145 ++--------------------
 3 files changed, 207 insertions(+), 132 deletions(-)
 create mode 100644 pkgs/by-name/zo/zotero-beta/darwin.nix
 create mode 100644 pkgs/by-name/zo/zotero-beta/linux.nix

diff --git a/pkgs/by-name/zo/zotero-beta/darwin.nix b/pkgs/by-name/zo/zotero-beta/darwin.nix
new file mode 100644
index 000000000000..bef7218a59bd
--- /dev/null
+++ b/pkgs/by-name/zo/zotero-beta/darwin.nix
@@ -0,0 +1,37 @@
+{
+  pname,
+  version,
+  meta,
+  stdenv,
+  fetchurl,
+  undmg,
+}:
+
+stdenv.mkDerivation rec {
+  inherit pname version meta;
+
+  src =
+    let
+      escapedVersion = lib.escapeURL version;
+    in
+    fetchurl {
+      url = "https://download.zotero.org/client/beta/${escapedVersion}/Zotero-${escapedVersion}.dmg";
+      hash = "sha256-LBFfBWsitApSdg41vsKT6i5Yk6NNLc7FV+BJGVmHv7E=";
+    };
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ undmg ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true; # breaks notarization
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications
+    cp -r Zotero.app $out/Applications
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/zo/zotero-beta/linux.nix b/pkgs/by-name/zo/zotero-beta/linux.nix
new file mode 100644
index 000000000000..5f842dc63320
--- /dev/null
+++ b/pkgs/by-name/zo/zotero-beta/linux.nix
@@ -0,0 +1,157 @@
+{
+  pname,
+  version,
+  meta,
+  lib,
+  stdenv,
+  fetchurl,
+  wrapGAppsHook3,
+  makeDesktopItem,
+  atk,
+  cairo,
+  dbus-glib,
+  firefox-esr,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libGL,
+  libva,
+  xorg,
+  libgbm,
+  nspr,
+  nss,
+  pango,
+  pciutils,
+  alsaSupport ? true,
+  alsa-lib,
+  jackSupport ? true,
+  libjack2,
+  pulseSupport ? true,
+  libpulseaudio,
+  sndioSupport ? true,
+  sndio,
+}:
+
+stdenv.mkDerivation rec {
+  inherit pname version meta;
+
+  src =
+    let
+      escapedVersion = lib.escapeURL version;
+    in
+    fetchurl {
+      url = "https://download.zotero.org/client/beta/${escapedVersion}/Zotero-${escapedVersion}_linux-x86_64.tar.xz";
+      hash = "sha256-tlIvUyp0wGQyyF1pvTqHaM019iV26mZlaqsgsRSzYMs=";
+    };
+
+  dontPatchELF = true;
+  nativeBuildInputs = [ wrapGAppsHook3 ];
+
+  libPath =
+    lib.makeLibraryPath (
+      [
+        atk
+        cairo
+        dbus-glib
+        firefox-esr
+        gdk-pixbuf
+        glib
+        gtk3
+        libGL
+        libva
+        xorg.libX11
+        xorg.libXcomposite
+        xorg.libXcursor
+        xorg.libXdamage
+        xorg.libXext
+        xorg.libXfixes
+        xorg.libXi
+        xorg.libXrandr
+        xorg.libXtst
+        xorg.libxcb
+        libgbm
+        nspr
+        nss
+        pango
+        pciutils
+      ]
+      ++ lib.optional alsaSupport alsa-lib
+      ++ lib.optional jackSupport libjack2
+      ++ lib.optional pulseSupport libpulseaudio
+      ++ lib.optional sndioSupport sndio
+    )
+    + ":"
+    + lib.makeSearchPathOutput "lib" "lib" [ stdenv.cc.cc ];
+
+  desktopItem = makeDesktopItem {
+    name = "zotero";
+    exec = "zotero -url %U";
+    icon = "zotero";
+    comment = meta.description;
+    desktopName = "Zotero";
+    genericName = "Reference Management";
+    categories = [
+      "Office"
+      "Database"
+    ];
+    startupNotify = true;
+    mimeTypes = [
+      "x-scheme-handler/zotero"
+      "text/plain"
+    ];
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    # Copy package contents to the output directory
+    mkdir -p "$prefix/usr/lib/zotero-bin-${version}"
+    cp -r * "$prefix/usr/lib/zotero-bin-${version}"
+
+    rm "$prefix/usr/lib/zotero-bin-${version}"/*.so
+    ln -sf ${nspr}/lib/libnspr4.so "$prefix/usr/lib/zotero-bin-${version}"/
+    ln -sf ${nspr}/lib/libplc4.so "$prefix/usr/lib/zotero-bin-${version}"/
+    ln -sf ${nspr}/lib/libplds4.so "$prefix/usr/lib/zotero-bin-${version}"/
+    ln -sf ${firefox-esr}/lib/firefox/libmozsandbox.so "$prefix/usr/lib/zotero-bin-${version}"/
+    ln -sf ${firefox-esr}/lib/firefox/libgkcodecs.so "$prefix/usr/lib/zotero-bin-${version}"/
+    ln -sf ${firefox-esr}/lib/firefox/liblgpllibs.so "$prefix/usr/lib/zotero-bin-${version}"/
+    ln -sf ${nss}/lib/libnss3.so "$prefix/usr/lib/zotero-bin-${version}"/
+    ln -sf ${nss}/lib/libnssutil3.so "$prefix/usr/lib/zotero-bin-${version}"/
+    ln -sf ${nss}/lib/libsmime3.so "$prefix/usr/lib/zotero-bin-${version}"/
+    ln -sf ${firefox-esr}/lib/firefox/libmozsqlite3.so "$prefix/usr/lib/zotero-bin-${version}"/
+    ln -sf ${nss}/lib/libssl3.so "$prefix/usr/lib/zotero-bin-${version}"/
+    ln -sf ${firefox-esr}/lib/firefox/libmozgtk.so "$prefix/usr/lib/zotero-bin-${version}"/
+    ln -sf ${firefox-esr}/lib/firefox/libmozwayland.so "$prefix/usr/lib/zotero-bin-${version}"/
+    ln -sf ${firefox-esr}/lib/firefox/libxul.so "$prefix/usr/lib/zotero-bin-${version}"/
+
+    mkdir -p "$out/bin"
+    ln -s "$prefix/usr/lib/zotero-bin-${version}/zotero" "$out/bin/"
+
+    # Install desktop file and icons
+    mkdir -p $out/share/applications
+    cp ${desktopItem}/share/applications/* $out/share/applications/
+    for size in 32 64 128; do
+      install -Dm444 icons/icon''${size}.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/zotero.png
+    done
+    install -Dm444 icons/symbolic.svg \
+      $out/share/icons/hicolor/symbolic/apps/zotero-symbolic.svg
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    for executable in \
+      zotero-bin plugin-container updater vaapitest \
+      minidump-analyzer glxtest
+    do
+      if [ -e "$out/usr/lib/zotero-bin-${version}/$executable" ]; then
+        patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+          "$out/usr/lib/zotero-bin-${version}/$executable"
+      fi
+    done
+    find . -executable -type f -exec \
+      patchelf --set-rpath "$libPath" \
+        "$out/usr/lib/zotero-bin-${version}/{}" \;
+  '';
+}
diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
index cb739c53a630..259a5bacdfdf 100644
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ b/pkgs/by-name/zo/zotero-beta/package.nix
@@ -1,149 +1,30 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  wrapGAppsHook3,
-  makeDesktopItem,
-  alsa-lib,
-  atk,
-  cairo,
-  dbus-glib,
-  firefox-esr,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  libGL,
-  nspr,
-  nss,
-  xorg,
-  libgbm,
-  pango,
-  pciutils,
+  callPackage,
 }:
 
-stdenv.mkDerivation rec {
+let
   pname = "zotero";
   version = "8.0-beta.10+5a96e7c90";
-
-  src =
-    let
-      escapedVersion = lib.escapeURL version;
-    in
-    fetchurl {
-      url = "https://download.zotero.org/client/beta/${escapedVersion}/Zotero-${escapedVersion}_linux-x86_64.tar.xz";
-      hash = "sha256-tlIvUyp0wGQyyF1pvTqHaM019iV26mZlaqsgsRSzYMs=";
-    };
-
-  dontPatchELF = true;
-  nativeBuildInputs = [ wrapGAppsHook3 ];
-
-  libPath =
-    lib.makeLibraryPath [
-      alsa-lib
-      atk
-      cairo
-      dbus-glib
-      gdk-pixbuf
-      glib
-      gtk3
-      libGL
-      xorg.libX11
-      xorg.libXcomposite
-      xorg.libXcursor
-      xorg.libXdamage
-      xorg.libXext
-      xorg.libXfixes
-      xorg.libXi
-      xorg.libXrandr
-      xorg.libXtst
-      xorg.libxcb
-      libgbm
-      pango
-      pciutils
-    ]
-    + ":"
-    + lib.makeSearchPathOutput "lib" "lib" [ stdenv.cc.cc ];
-
-  desktopItem = makeDesktopItem {
-    name = "zotero";
-    exec = "zotero -url %U";
-    icon = "zotero";
-    comment = meta.description;
-    desktopName = "Zotero";
-    genericName = "Reference Management";
-    categories = [
-      "Office"
-      "Database"
-    ];
-    startupNotify = true;
-    mimeTypes = [
-      "x-scheme-handler/zotero"
-      "text/plain"
-    ];
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    pkg_dir="$prefix/usr/lib/zotero-bin-${version}"
-
-    # Copy package contents to the output directory
-    mkdir -p "$pkg_dir"
-    cp -r * "$pkg_dir"
-
-    ln -sf ${nss}/lib/libfreeblpriv3.so "$pkg_dir/libfreeblpriv3.so"
-    ln -sf ${firefox-esr}/lib/firefox/libgkcodecs.so "$pkg_dir/libgkcodecs.so"
-    ln -sf ${firefox-esr}/lib/firefox/libmozsqlite3.so "$pkg_dir/libmozsqlite3.so"
-    ln -sf ${nspr}/lib/libnspr4.so "$pkg_dir/libnspr4.so"
-    ln -sf ${nss}/lib/libnss3.so "$pkg_dir/libnss3.so"
-    ln -sf ${nss}/lib/libnssckbi.so "$pkg_dir/libnssckbi.so"
-    ln -sf ${nss}/lib/libnssutil3.so "$pkg_dir/libnssutil3.so"
-    ln -sf ${nss}/lib/libsoftokn3.so "$pkg_dir/libsoftokn3.so"
-    ln -sf ${nss}/lib/libssl3.so "$pkg_dir/libssl3.so"
-    ln -sf ${firefox-esr}/lib/firefox/libxul.so "$pkg_dir/libxul.so"
-
-    mkdir -p "$out/bin"
-    ln -s "$pkg_dir/zotero" "$out/bin/"
-
-    # Install desktop file and icons
-    mkdir -p $out/share/applications
-    cp ${desktopItem}/share/applications/* $out/share/applications/
-    for size in 32 64 128; do
-      install -Dm444 icons/icon''${size}.png \
-        $out/share/icons/hicolor/''${size}x''${size}/apps/zotero.png
-    done
-    install -Dm444 icons/symbolic.svg \
-      $out/share/icons/hicolor/symbolic/apps/zotero-symbolic.svg
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    for executable in \
-      zotero-bin plugin-container updater vaapitest \
-      minidump-analyzer glxtest
-    do
-      if [ -e "$out/usr/lib/zotero-bin-${version}/$executable" ]; then
-        patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-          "$out/usr/lib/zotero-bin-${version}/$executable"
-      fi
-    done
-    find . -executable -type f -exec \
-      patchelf --set-rpath "$libPath" \
-        "$out/usr/lib/zotero-bin-${version}/{}" \;
-  '';
-
   meta = {
     homepage = "https://www.zotero.org";
-    downloadPage = "https://www.zotero.org/support/beta_builds";
     description = "Collect, organize, cite, and share your research sources";
     mainProgram = "zotero";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     license = lib.licenses.agpl3Only;
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
     maintainers = with lib.maintainers; [
       atila
       justanotherariel
     ];
   };
-}
+in
+if stdenv.hostPlatform.isDarwin then
+  callPackage ./darwin.nix { inherit pname version meta; }
+else
+  callPackage ./linux.nix { inherit pname version meta; }
