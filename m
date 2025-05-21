From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] zotero-beta: merge with zotero
Date: Wed, 21 May 2025 16:14:46 +0000
Message-ID: <409474.patch.b51f443dbfd8@nixpkgs.nixlore.dev>
In-Reply-To: <409474@nixpkgs.nixlore.dev>
References: <409474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409474/commits/b51f443dbfd858cd450f71b2535f75c673f4c099
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero-beta/darwin.nix     |  37 -----
 pkgs/by-name/zo/zotero-beta/linux.nix      | 156 ---------------------
 pkgs/by-name/zo/zotero-beta/package.nix    |  36 -----
 pkgs/by-name/zo/zotero-beta/sources.nix    |  30 ----
 pkgs/by-name/zo/zotero-beta/update.sh      |  73 ----------
 pkgs/by-name/zo/zotero/darwin.nix          |  17 ++-
 pkgs/by-name/zo/zotero/linux.nix           |  59 +++++---
 pkgs/by-name/zo/zotero/package.nix         |  35 +++--
 pkgs/by-name/zo/zotero/sources-beta.nix    |  30 ++++
 pkgs/by-name/zo/zotero/sources-release.nix |  23 +++
 pkgs/by-name/zo/zotero/update.sh           |  80 +++++++++++
 pkgs/top-level/all-packages.nix            |   4 +
 12 files changed, 217 insertions(+), 363 deletions(-)
 delete mode 100644 pkgs/by-name/zo/zotero-beta/darwin.nix
 delete mode 100644 pkgs/by-name/zo/zotero-beta/linux.nix
 delete mode 100644 pkgs/by-name/zo/zotero-beta/package.nix
 delete mode 100644 pkgs/by-name/zo/zotero-beta/sources.nix
 delete mode 100755 pkgs/by-name/zo/zotero-beta/update.sh
 create mode 100644 pkgs/by-name/zo/zotero/sources-beta.nix
 create mode 100644 pkgs/by-name/zo/zotero/sources-release.nix
 create mode 100755 pkgs/by-name/zo/zotero/update.sh

diff --git a/pkgs/by-name/zo/zotero-beta/darwin.nix b/pkgs/by-name/zo/zotero-beta/darwin.nix
deleted file mode 100644
index 92f0e5c23e1e..000000000000
--- a/pkgs/by-name/zo/zotero-beta/darwin.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  pname,
-  version,
-  src,
-  meta,
-  stdenv,
-  fetchurl,
-  undmg,
-}:
-
-stdenv.mkDerivation rec {
-  inherit
-    pname
-    version
-    src
-    meta
-    ;
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [ undmg ];
-
-  dontConfigure = true;
-  dontBuild = true;
-  dontFixup = true; # breaks notarization
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    cp -r Zotero.app $out/Applications
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update.sh;
-}
diff --git a/pkgs/by-name/zo/zotero-beta/linux.nix b/pkgs/by-name/zo/zotero-beta/linux.nix
deleted file mode 100644
index 258c74693ae6..000000000000
--- a/pkgs/by-name/zo/zotero-beta/linux.nix
+++ /dev/null
@@ -1,156 +0,0 @@
-{
-  pname,
-  version,
-  src,
-  meta,
-  lib,
-  stdenv,
-  fetchurl,
-  wrapGAppsHook3,
-  makeDesktopItem,
-  atk,
-  cairo,
-  dbus-glib,
-  firefox-esr,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  libGL,
-  libva,
-  xorg,
-  libgbm,
-  nspr,
-  nss,
-  pango,
-  pciutils,
-  alsaSupport ? true,
-  alsa-lib,
-  jackSupport ? true,
-  libjack2,
-  pulseSupport ? true,
-  libpulseaudio,
-  sndioSupport ? true,
-  sndio,
-}:
-
-stdenv.mkDerivation rec {
-  inherit
-    pname
-    version
-    src
-    meta
-    ;
-
-  dontPatchELF = true;
-  nativeBuildInputs = [ wrapGAppsHook3 ];
-
-  libPath =
-    lib.makeLibraryPath (
-      [
-        atk
-        cairo
-        dbus-glib
-        firefox-esr
-        gdk-pixbuf
-        glib
-        gtk3
-        libGL
-        libva
-        xorg.libX11
-        xorg.libXcomposite
-        xorg.libXcursor
-        xorg.libXdamage
-        xorg.libXext
-        xorg.libXfixes
-        xorg.libXi
-        xorg.libXrandr
-        xorg.libXtst
-        xorg.libxcb
-        libgbm
-        nspr
-        nss
-        pango
-        pciutils
-      ]
-      ++ lib.optional alsaSupport alsa-lib
-      ++ lib.optional jackSupport libjack2
-      ++ lib.optional pulseSupport libpulseaudio
-      ++ lib.optional sndioSupport sndio
-    )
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
-    # Copy package contents to the output directory
-    mkdir -p "$prefix/usr/lib/zotero-bin-${version}"
-    cp -r * "$prefix/usr/lib/zotero-bin-${version}"
-
-    rm "$prefix/usr/lib/zotero-bin-${version}"/*.so
-    ln -sf ${nspr}/lib/libnspr4.so "$prefix/usr/lib/zotero-bin-${version}"/
-    ln -sf ${nspr}/lib/libplc4.so "$prefix/usr/lib/zotero-bin-${version}"/
-    ln -sf ${nspr}/lib/libplds4.so "$prefix/usr/lib/zotero-bin-${version}"/
-    ln -sf ${firefox-esr}/lib/firefox/libmozsandbox.so "$prefix/usr/lib/zotero-bin-${version}"/
-    ln -sf ${firefox-esr}/lib/firefox/libgkcodecs.so "$prefix/usr/lib/zotero-bin-${version}"/
-    ln -sf ${firefox-esr}/lib/firefox/liblgpllibs.so "$prefix/usr/lib/zotero-bin-${version}"/
-    ln -sf ${nss}/lib/libnss3.so "$prefix/usr/lib/zotero-bin-${version}"/
-    ln -sf ${nss}/lib/libnssutil3.so "$prefix/usr/lib/zotero-bin-${version}"/
-    ln -sf ${nss}/lib/libsmime3.so "$prefix/usr/lib/zotero-bin-${version}"/
-    ln -sf ${firefox-esr}/lib/firefox/libmozsqlite3.so "$prefix/usr/lib/zotero-bin-${version}"/
-    ln -sf ${nss}/lib/libssl3.so "$prefix/usr/lib/zotero-bin-${version}"/
-    ln -sf ${firefox-esr}/lib/firefox/libmozgtk.so "$prefix/usr/lib/zotero-bin-${version}"/
-    ln -sf ${firefox-esr}/lib/firefox/libmozwayland.so "$prefix/usr/lib/zotero-bin-${version}"/
-    ln -sf ${firefox-esr}/lib/firefox/libxul.so "$prefix/usr/lib/zotero-bin-${version}"/
-
-    mkdir -p "$out/bin"
-    ln -s "$prefix/usr/lib/zotero-bin-${version}/zotero" "$out/bin/"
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
-  passthru.updateScript = ./update.sh;
-}
diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
deleted file mode 100644
index 0c92ec66bd5f..000000000000
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  sources ? ./sources.nix,
-
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  callPackage,
-}:
-
-let
-  inherit (stdenvNoCC.hostPlatform) system;
-
-  pname = "zotero";
-  sources = import ./sources.nix { inherit fetchurl; };
-  meta = {
-    homepage = "https://www.zotero.org";
-    description = "Collect, organize, cite, and share your research sources";
-    mainProgram = "zotero";
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-    license = lib.licenses.agpl3Only;
-    platforms = [
-      "aarch64-darwin"
-      "aarch64-linux"
-      "x86_64-darwin"
-      "x86_64-linux"
-    ];
-    maintainers = with lib.maintainers; [
-      atila
-      justanotherariel
-    ];
-  };
-in
-callPackage (if stdenvNoCC.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
-  inherit pname meta;
-  inherit (sources.${system} or (throw "Unsupported system: ${system}")) version src;
-}
diff --git a/pkgs/by-name/zo/zotero-beta/sources.nix b/pkgs/by-name/zo/zotero-beta/sources.nix
deleted file mode 100644
index 63c97e97b389..000000000000
--- a/pkgs/by-name/zo/zotero-beta/sources.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-# Generated by ./update.sh - do not update manually!
-# Last updated: 2025-10-08
-{ fetchurl }:
-let
-  any-darwin = {
-    version = "8.0-beta.10+5a96e7c90";
-    src = fetchurl {
-      url = "https://download.zotero.org/client/beta/8.0-beta.10%2B5a96e7c90/Zotero-8.0-beta.10%2B5a96e7c90.dmg";
-      hash = "sha256-LBFfBWsitApSdg41vsKT6i5Yk6NNLc7FV+BJGVmHv7E=";
-    };
-  };
-in
-{
-  aarch64-darwin = any-darwin;
-  x86_64-darwin = any-darwin;
-  aarch64-linux = {
-    version = "8.0-beta.10+5a96e7c90";
-    src = fetchurl {
-      url = "https://download.zotero.org/client/beta/8.0-beta.10%2B5a96e7c90/Zotero-8.0-beta.10%2B5a96e7c90_linux-arm64.tar.xz";
-      hash = "sha256-Iu2p07aSXJ1axYJbVw6U7IHr7MuEarAjBSdrT//r4dA=";
-    };
-  };
-  x86_64-linux = {
-    version = "8.0-beta.10+5a96e7c90";
-    src = fetchurl {
-      url = "https://download.zotero.org/client/beta/8.0-beta.10%2B5a96e7c90/Zotero-8.0-beta.10%2B5a96e7c90_linux-x86_64.tar.xz";
-      hash = "sha256-tlIvUyp0wGQyyF1pvTqHaM019iV26mZlaqsgsRSzYMs=";
-    };
-  };
-}
diff --git a/pkgs/by-name/zo/zotero-beta/update.sh b/pkgs/by-name/zo/zotero-beta/update.sh
deleted file mode 100755
index 9c4b43045a2b..000000000000
--- a/pkgs/by-name/zo/zotero-beta/update.sh
+++ /dev/null
@@ -1,73 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -i bash --pure --keep GITHUB_TOKEN -p nix git curl cacert nix-prefetch-git jq
-
-set -euo pipefail
-
-cd $(readlink -e $(dirname "${BASH_SOURCE[0]}"))
-
-find_url() {
-    curl -sI "https://www.zotero.org/download/client/dl?platform=$1&channel=$2" | sed -n 's/^location: //ip' | tr -d '\r\n'
-}
-
-extract_version() {
-    echo $1 | sed -n 's|.*/client/[^/]\{1,\}/\([^/]\{1,\}\)/.*|\1|p' | sed 's/%2B/+/g'
-}
-
-# darwin
-
-darwin_url=$(find_url mac beta)
-
-darwin_version=$(extract_version $darwin_url)
-
-darwin_hash=$(nix-prefetch-url --name $(basename $(echo $darwin_url | sed 's/%2B/+/g')) $darwin_url)
-
-# use friendlier hashes
-darwin_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$darwin_hash")
-
-# linux
-
-linux_aarch64_url=$(find_url linux-arm64 beta)
-linux_x86_64_url=$(find_url linux-x86_64 beta)
-
-linux_aarch64_version=$(extract_version $linux_aarch64_url)
-linux_x86_64_version=$(extract_version $linux_x86_64_url)
-
-linux_aarch64_hash=$(nix-prefetch-url --name $(basename $(echo $linux_aarch64_url | sed 's/%2B/+/g')) $linux_aarch64_url)
-linux_x86_64_hash=$(nix-prefetch-url --name $(basename $(echo $linux_x86_64_url | sed 's/%2B/+/g')) $linux_x86_64_url)
-
-# use friendlier hashes
-linux_aarch64_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$linux_aarch64_hash")
-linux_x86_64_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$linux_x86_64_hash")
-
-cat >sources.nix <<EOF
-# Generated by ./update.sh - do not update manually!
-# Last updated: $(date +%F)
-{ fetchurl }:
-let
-  any-darwin = {
-    version = "$darwin_version";
-    src = fetchurl {
-      url = "$darwin_url";
-      hash = "$darwin_hash";
-    };
-  };
-in
-{
-  aarch64-darwin = any-darwin;
-  x86_64-darwin = any-darwin;
-  aarch64-linux = {
-    version = "$linux_aarch64_version";
-    src = fetchurl {
-      url = "$linux_aarch64_url";
-      hash = "$linux_aarch64_hash";
-    };
-  };
-  x86_64-linux = {
-    version = "$linux_x86_64_version";
-    src = fetchurl {
-      url = "$linux_x86_64_url";
-      hash = "$linux_x86_64_hash";
-    };
-  };
-}
-EOF
diff --git a/pkgs/by-name/zo/zotero/darwin.nix b/pkgs/by-name/zo/zotero/darwin.nix
index f7aaebb8993f..2354c1424bf7 100644
--- a/pkgs/by-name/zo/zotero/darwin.nix
+++ b/pkgs/by-name/zo/zotero/darwin.nix
@@ -1,19 +1,24 @@
 {
+  channel,
   pname,
   version,
+  src,
+  passthru,
   meta,
   stdenv,
   fetchurl,
   undmg,
 }:
 
-stdenv.mkDerivation rec {
-  inherit pname version meta;
+stdenv.mkDerivation {
+  inherit
+    pname
+    version
+    src
+    passthru
+    meta
+    ;
 
-  src = fetchurl {
-    url = "https://download.zotero.org/client/release/${version}/Zotero-${version}.dmg";
-    hash = "sha256-DeiQbg8wMFHsJ/jlbGj3wdXrRsGLJ0tOyGRex2w43lU=";
-  };
   sourceRoot = ".";
 
   nativeBuildInputs = [ undmg ];
diff --git a/pkgs/by-name/zo/zotero/linux.nix b/pkgs/by-name/zo/zotero/linux.nix
index f0626da413fa..93a35cc91f55 100644
--- a/pkgs/by-name/zo/zotero/linux.nix
+++ b/pkgs/by-name/zo/zotero/linux.nix
@@ -1,6 +1,9 @@
 {
+  channel,
   pname,
   version,
+  src,
+  passthru,
   meta,
   lib,
   stdenv,
@@ -10,13 +13,17 @@
   atk,
   cairo,
   dbus-glib,
+  firefox-esr,
   gdk-pixbuf,
   glib,
   gtk3,
+  libgcc,
   libGL,
   libva,
   xorg,
   libgbm,
+  nspr,
+  nss,
   pango,
   pciutils,
   alsaSupport ? true,
@@ -29,13 +36,14 @@
   sndio,
 }:
 
-stdenv.mkDerivation rec {
-  inherit pname version meta;
-
-  src = fetchurl {
-    url = "https://download.zotero.org/client/release/${version}/Zotero-${version}_linux-x86_64.tar.bz2";
-    hash = "sha256-L2Mvi11X4YBU4ezHDJosl7qHClmzUwmghvXG8TChA8c=";
-  };
+stdenv.mkDerivation (finalAttrs: {
+  inherit
+    pname
+    version
+    src
+    passthru
+    meta
+    ;
 
   dontPatchELF = true;
   nativeBuildInputs = [ wrapGAppsHook3 ];
@@ -77,7 +85,7 @@ stdenv.mkDerivation rec {
     name = "zotero";
     exec = "zotero -url %U";
     icon = "zotero";
-    comment = meta.description;
+    comment = finalAttrs.meta.description;
     desktopName = "Zotero";
     genericName = "Reference Management";
     categories = [
@@ -95,14 +103,33 @@ stdenv.mkDerivation rec {
     runHook preInstall
 
     # Copy package contents to the output directory
-    mkdir -p "$prefix/usr/lib/zotero-bin-${version}"
-    cp -r * "$prefix/usr/lib/zotero-bin-${version}"
+    mkdir -p "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+    cp -r * "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+
+    ${lib.optionalString (channel == "beta") ''
+      rm "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"/*.so
+      ln -sf ${nspr}/lib/libnspr4.so "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+      ln -sf ${nspr}/lib/libplc4.so "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+      ln -sf ${nspr}/lib/libplds4.so "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+      ln -sf ${firefox-esr}/lib/firefox/libmozsandbox.so "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+      ln -sf ${firefox-esr}/lib/firefox/libgkcodecs.so "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+      ln -sf ${firefox-esr}/lib/firefox/liblgpllibs.so "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+      ln -sf ${nss}/lib/libnss3.so "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+      ln -sf ${nss}/lib/libnssutil3.so "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+      ln -sf ${nss}/lib/libsmime3.so "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+      ln -sf ${firefox-esr}/lib/firefox/libmozsqlite3.so "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+      ln -sf ${nss}/lib/libssl3.so "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+      ln -sf ${firefox-esr}/lib/firefox/libmozgtk.so "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+      ln -sf ${firefox-esr}/lib/firefox/libmozwayland.so "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+      ln -sf ${firefox-esr}/lib/firefox/libxul.so "$prefix/usr/lib/zotero-bin-${finalAttrs.version}"
+    ''}
+
     mkdir -p "$out/bin"
-    ln -s "$prefix/usr/lib/zotero-bin-${version}/zotero" "$out/bin/"
+    ln -s "$prefix/usr/lib/zotero-bin-${finalAttrs.version}/zotero" "$out/bin/"
 
     # Install desktop file and icons
     mkdir -p $out/share/applications
-    cp ${desktopItem}/share/applications/* $out/share/applications/
+    cp ${finalAttrs.desktopItem}/share/applications/* $out/share/applications/
     for size in 32 64 128; do
       install -Dm444 icons/icon''${size}.png \
         $out/share/icons/hicolor/''${size}x''${size}/apps/zotero.png
@@ -118,13 +145,13 @@ stdenv.mkDerivation rec {
       zotero-bin plugin-container updater vaapitest \
       minidump-analyzer glxtest
     do
-      if [ -e "$out/usr/lib/zotero-bin-${version}/$executable" ]; then
+      if [ -e "$out/usr/lib/zotero-bin-${finalAttrs.version}/$executable" ]; then
         patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-          "$out/usr/lib/zotero-bin-${version}/$executable"
+          "$out/usr/lib/zotero-bin-${finalAttrs.version}/$executable"
       fi
     done
     find . -executable -type f -exec \
       patchelf --set-rpath "$libPath" \
-        "$out/usr/lib/zotero-bin-${version}/{}" \;
+        "$out/usr/lib/zotero-bin-${finalAttrs.version}/{}" \;
   '';
-}
+})
diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 7abf2bd8e4e8..2b151f96e92e 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -1,12 +1,23 @@
 {
+  channel ? "release",
+
   lib,
-  stdenv,
+  stdenvNoCC,
+  fetchurl,
   callPackage,
 }:
 
 let
+  inherit (stdenvNoCC.hostPlatform) system;
+
   pname = "zotero";
-  version = "7.0.20";
+  sources = import ./sources-${channel}.nix { inherit fetchurl; };
+  passthru = {
+    updateScript = [
+      ./update.sh
+      channel
+    ];
+  };
   meta = {
     homepage = "https://www.zotero.org";
     description = "Collect, organize, cite, and share your research sources";
@@ -14,17 +25,23 @@ let
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     license = lib.licenses.agpl3Only;
     platforms = [
-      "x86_64-linux"
-      "x86_64-darwin"
       "aarch64-darwin"
-    ];
+      "x86_64-darwin"
+      "x86_64-linux"
+    ]
+    ++ lib.optional (channel == "beta") "aarch64-linux";
     maintainers = with lib.maintainers; [
       atila
       justanotherariel
     ];
   };
 in
-if stdenv.hostPlatform.isDarwin then
-  callPackage ./darwin.nix { inherit pname version meta; }
-else
-  callPackage ./linux.nix { inherit pname version meta; }
+callPackage (if stdenvNoCC.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
+  inherit
+    channel
+    pname
+    meta
+    passthru
+    ;
+  inherit (sources.${system} or (throw "Unsupported system: ${system}")) version src;
+}
diff --git a/pkgs/by-name/zo/zotero/sources-beta.nix b/pkgs/by-name/zo/zotero/sources-beta.nix
new file mode 100644
index 000000000000..63c97e97b389
--- /dev/null
+++ b/pkgs/by-name/zo/zotero/sources-beta.nix
@@ -0,0 +1,30 @@
+# Generated by ./update.sh - do not update manually!
+# Last updated: 2025-10-08
+{ fetchurl }:
+let
+  any-darwin = {
+    version = "8.0-beta.10+5a96e7c90";
+    src = fetchurl {
+      url = "https://download.zotero.org/client/beta/8.0-beta.10%2B5a96e7c90/Zotero-8.0-beta.10%2B5a96e7c90.dmg";
+      hash = "sha256-LBFfBWsitApSdg41vsKT6i5Yk6NNLc7FV+BJGVmHv7E=";
+    };
+  };
+in
+{
+  aarch64-darwin = any-darwin;
+  x86_64-darwin = any-darwin;
+  aarch64-linux = {
+    version = "8.0-beta.10+5a96e7c90";
+    src = fetchurl {
+      url = "https://download.zotero.org/client/beta/8.0-beta.10%2B5a96e7c90/Zotero-8.0-beta.10%2B5a96e7c90_linux-arm64.tar.xz";
+      hash = "sha256-Iu2p07aSXJ1axYJbVw6U7IHr7MuEarAjBSdrT//r4dA=";
+    };
+  };
+  x86_64-linux = {
+    version = "8.0-beta.10+5a96e7c90";
+    src = fetchurl {
+      url = "https://download.zotero.org/client/beta/8.0-beta.10%2B5a96e7c90/Zotero-8.0-beta.10%2B5a96e7c90_linux-x86_64.tar.xz";
+      hash = "sha256-tlIvUyp0wGQyyF1pvTqHaM019iV26mZlaqsgsRSzYMs=";
+    };
+  };
+}
diff --git a/pkgs/by-name/zo/zotero/sources-release.nix b/pkgs/by-name/zo/zotero/sources-release.nix
new file mode 100644
index 000000000000..45cfed7a0d0f
--- /dev/null
+++ b/pkgs/by-name/zo/zotero/sources-release.nix
@@ -0,0 +1,23 @@
+# Generated by ./update.sh - do not update manually!
+# Last updated: 2025-10-08
+{ fetchurl }:
+let
+  any-darwin = {
+    version = "7.0.26";
+    src = fetchurl {
+      url = "https://download.zotero.org/client/release/7.0.26/Zotero-7.0.26.dmg";
+      hash = "sha256-5TVWYwJhxOHMQIjp8zm9qC3FoudFtGzubgmi5je6oVQ=";
+    };
+  };
+in
+{
+  aarch64-darwin = any-darwin;
+  x86_64-darwin = any-darwin;
+  x86_64-linux = {
+    version = "7.0.24";
+    src = fetchurl {
+      url = "https://download.zotero.org/client/release/7.0.24/Zotero-7.0.24_linux-x86_64.tar.bz2";
+      hash = "sha256-qbeMsroWPSkDbufsi3yI665DcKP79SVddJSQad211qA=";
+    };
+  };
+}
diff --git a/pkgs/by-name/zo/zotero/update.sh b/pkgs/by-name/zo/zotero/update.sh
new file mode 100755
index 000000000000..24383e446fbb
--- /dev/null
+++ b/pkgs/by-name/zo/zotero/update.sh
@@ -0,0 +1,80 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i bash --pure --keep GITHUB_TOKEN -p nix git curl cacert nix-prefetch-git jq
+
+set -euo pipefail
+
+cd $(readlink -e $(dirname "${BASH_SOURCE[0]}"))
+
+channel="$1"
+
+find_url() {
+    curl -sI "https://www.zotero.org/download/client/dl?platform=$1&channel=$channel" | sed -n 's/^location: //ip' | tr -d '\r\n'
+}
+
+extract_version() {
+    echo "$1" | sed -n 's|.*/client/[^/]\{1,\}/\([^/]\{1,\}\)/.*|\1|p' | sed 's/%2B/+/g'
+}
+
+# any-darwin
+darwin_url=$(find_url mac)
+darwin_version=$(extract_version "$darwin_url")
+darwin_name=$(echo "$darwin_url" | sed 's|.*/\([^/]*\)|\1|' | sed 's/%2B/+/g')
+darwin_hash=$(nix-prefetch-url "$darwin_url" --name "$darwin_name")
+darwin_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$darwin_hash")
+
+if test "$channel" = beta; then
+  # aarch64-linux
+  linux_aarch64_url=$(find_url linux-arm64)
+  linux_aarch64_version=$(extract_version "$linux_aarch64_url")
+  linux_aarch64_name=$(echo "$linux_aarch64_url" | sed 's|.*/\([^/]*\)|\1|' | sed 's/%2B/+/g')
+  linux_aarch64_hash=$(nix-prefetch-url "$linux_aarch64_url" --name "$linux_aarch64_name")
+  linux_aarch64_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$linux_aarch64_hash")
+fi
+
+# x86_64-linux
+linux_x86_64_url=$(find_url linux-x86_64)
+linux_x86_64_version=$(extract_version "$linux_x86_64_url")
+linux_x86_64_name=$(echo "$linux_x86_64_url" | sed 's|.*/\([^/]*\)|\1|' | sed 's/%2B/+/g')
+linux_x86_64_hash=$(nix-prefetch-url "$linux_x86_64_url" --name "$linux_x86_64_name")
+linux_x86_64_hash=$(nix --extra-experimental-features nix-command hash convert --to sri --hash-algo sha256 "$linux_x86_64_hash")
+
+cat >sources-$channel.nix <<EOF
+# Generated by ./update.sh - do not update manually!
+# Last updated: $(date +%F)
+{ fetchurl }:
+let
+  any-darwin = {
+    version = "$darwin_version";
+    src = fetchurl {
+      url = "$darwin_url";
+      hash = "$darwin_hash";
+    };
+  };
+in
+{
+  aarch64-darwin = any-darwin;
+  x86_64-darwin = any-darwin;
+EOF
+
+if test "$channel" = beta; then
+  cat >>sources-$channel.nix <<EOF
+  aarch64-linux = {
+    version = "$linux_aarch64_version";
+    src = fetchurl {
+      url = "$linux_aarch64_url";
+      hash = "$linux_aarch64_hash";
+    };
+  };
+EOF
+fi
+
+cat >>sources-$channel.nix <<EOF
+  x86_64-linux = {
+    version = "$linux_x86_64_version";
+    src = fetchurl {
+      url = "$linux_x86_64_url";
+      hash = "$linux_x86_64_hash";
+    };
+  };
+}
+EOF
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 798adf664c28..907b014db1ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13149,6 +13149,10 @@ with pkgs;
     SDL_image = SDL_image.override { SDL = SDL_sixel; };
   };
 
+  zotero-beta = pkgs.zotero.override {
+    channel = "beta";
+  };
+
   zotero_7 = pkgs.zotero;
 
   zynaddsubfx = callPackage ../applications/audio/zynaddsubfx {
