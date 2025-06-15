From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] miru: rename to hayase, 5.5.10 -> 6.3.9
Date: Sun, 15 Jun 2025 07:59:50 +0000
Message-ID: <416897.patch.a49b5176267d@nixpkgs.nixlore.dev>
In-Reply-To: <416897@nixpkgs.nixlore.dev>
References: <416897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416897/commits/a49b5176267da54d2653012483ef50f435792c13
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hayase/darwin.nix  | 39 +++++++++++++++++++++
 pkgs/by-name/ha/hayase/linux.nix   | 43 +++++++++++++++++++++++
 pkgs/by-name/ha/hayase/package.nix | 56 ++++++++++++++++++++++++++++++
 pkgs/by-name/ha/hayase/update.sh   | 52 +++++++++++++++++++++++++++
 pkgs/by-name/mi/miru/darwin.nix    | 39 ---------------------
 pkgs/by-name/mi/miru/linux.nix     | 43 -----------------------
 pkgs/by-name/mi/miru/package.nix   | 56 ------------------------------
 pkgs/by-name/mi/miru/update.sh     | 52 ---------------------------
 pkgs/top-level/aliases.nix         |  1 +
 9 files changed, 191 insertions(+), 190 deletions(-)
 create mode 100644 pkgs/by-name/ha/hayase/darwin.nix
 create mode 100644 pkgs/by-name/ha/hayase/linux.nix
 create mode 100644 pkgs/by-name/ha/hayase/package.nix
 create mode 100755 pkgs/by-name/ha/hayase/update.sh
 delete mode 100644 pkgs/by-name/mi/miru/darwin.nix
 delete mode 100644 pkgs/by-name/mi/miru/linux.nix
 delete mode 100644 pkgs/by-name/mi/miru/package.nix
 delete mode 100755 pkgs/by-name/mi/miru/update.sh

diff --git a/pkgs/by-name/ha/hayase/darwin.nix b/pkgs/by-name/ha/hayase/darwin.nix
new file mode 100644
index 000000000000..1ccefd312779
--- /dev/null
+++ b/pkgs/by-name/ha/hayase/darwin.nix
@@ -0,0 +1,39 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  _7zz,
+  makeWrapper,
+
+  pname,
+  version,
+  meta,
+  passthru,
+}:
+stdenvNoCC.mkDerivation rec {
+  inherit
+    pname
+    version
+    meta
+    passthru
+    ;
+
+  src = fetchurl {
+    url = "https://github.com/ThaUnknown/miru/releases/download/v${version}/mac-hayase-${version}-mac.dmg";
+    hash = "sha256-kaaDifxN2Zrkf93tcIkirMD7KlJ6qsaciLfASiUS+U0=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    _7zz
+    makeWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/{bin,Applications}
+    cp -r Hayase.app $out/Applications/
+    makeWrapper $out/Applications/Hayase.app/Contents/MacOS/Hayase $out/bin/hayase
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/ha/hayase/linux.nix b/pkgs/by-name/ha/hayase/linux.nix
new file mode 100644
index 000000000000..2ea623e743fb
--- /dev/null
+++ b/pkgs/by-name/ha/hayase/linux.nix
@@ -0,0 +1,43 @@
+{
+  fetchurl,
+  makeWrapper,
+  appimageTools,
+
+  pname,
+  version,
+  meta,
+  passthru,
+}:
+
+appimageTools.wrapType2 rec {
+  inherit
+    pname
+    version
+    meta
+    passthru
+    ;
+
+  src = fetchurl {
+    url = "https://github.com/ThaUnknown/miru/releases/download/v${version}/linux-hayase-${version}-linux.AppImage";
+    name = "${pname}-${version}.AppImage";
+    hash = "sha256-RlANC9NNzLTtFvOwz6UoCaW6Zr6K5IhihUABGoXhCv0=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands =
+    let
+      contents = appimageTools.extractType2 { inherit pname version src; };
+    in
+    ''
+      mkdir -p "$out/share/applications"
+      mkdir -p "$out/share/lib/hayase"
+      cp -r ${contents}/{locales,resources} "$out/share/lib/hayase"
+      cp -r ${contents}/usr/* "$out"
+      cp "${contents}/hayase.desktop" "$out/share/applications/"
+      # https://github.com/ThaUnknown/miru/issues/562
+      # Hayase does not work under wayland currently, so force it to use X11
+      wrapProgram $out/bin/hayase --set ELECTRON_OZONE_PLATFORM_HINT x11
+      substituteInPlace $out/share/applications/hayase.desktop --replace 'Exec=AppRun' 'Exec=hayase'
+    '';
+}
diff --git a/pkgs/by-name/ha/hayase/package.nix b/pkgs/by-name/ha/hayase/package.nix
new file mode 100644
index 000000000000..bd0470658311
--- /dev/null
+++ b/pkgs/by-name/ha/hayase/package.nix
@@ -0,0 +1,56 @@
+{
+  stdenv,
+  lib,
+  callPackage,
+}:
+let
+  pname = "hayase";
+  version = "6.3.9";
+  meta = {
+    description = "Stream anime torrents, real-time with no waiting for downloads";
+    homepage = "https://miru.watch";
+    license = lib.licenses.bsl11;
+    maintainers = with lib.maintainers; [
+      d4ilyrun
+      matteopacini
+    ];
+    mainProgram = "hayase";
+
+    platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+
+    longDescription = ''
+      A pure JS BitTorrent streaming environment, with a built-in list manager.
+      Imagine qBit + Taiga + MPV, all in a single package, but streamed real-time.
+      Completely ad free with no tracking/data collection.
+
+      This app is meant to feel look, work and perform like a streaming website/app,
+      while providing all the advantages of torrenting, like file downloads,
+      higher download speeds, better video quality and quicker releases.
+
+      Unlike qBit's sequential, seeking into undownloaded data will prioritise downloading that data,
+      instead of flat out closing MPV.
+    '';
+  };
+  passthru = {
+    updateScript = ./update.sh;
+  };
+in
+if stdenv.hostPlatform.isDarwin then
+  callPackage ./darwin.nix {
+    inherit
+      pname
+      version
+      meta
+      passthru
+      ;
+  }
+else
+  callPackage ./linux.nix {
+    inherit
+      pname
+      version
+      meta
+      passthru
+      ;
+  }
diff --git a/pkgs/by-name/ha/hayase/update.sh b/pkgs/by-name/ha/hayase/update.sh
new file mode 100755
index 000000000000..9b0dc1aeefa7
--- /dev/null
+++ b/pkgs/by-name/ha/hayase/update.sh
@@ -0,0 +1,52 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq gnused
+
+set -euo pipefail
+
+ROOT="$(dirname "$(readlink -f "$0")")"
+if [[ ! "$(basename $ROOT)" == "hayase" || ! -f "$ROOT/package.nix" ]]; then
+    echo "error: Not in the hayase folder" >&2
+    exit 1
+fi
+
+PACKAGE_NIX="$ROOT/package.nix"
+LINUX_NIX="$ROOT/linux.nix"
+DARWIN_NIX="$ROOT/darwin.nix"
+
+HAYASE_LATEST_VER="$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/ThaUnknown/miru/releases/latest" | jq -r .tag_name | sed 's/^v//')"
+HAYASE_CURRENT_VER="$(grep -oP 'version = "\K[^"]+' "$PACKAGE_NIX")"
+
+if [[ "$HAYASE_LATEST_VER" == "null" ]]; then
+    echo "error: could not fetch hayase latest version from GitHub API" >&2
+    exit 1
+fi
+
+if [[ "$HAYASE_LATEST_VER" == "$HAYASE_CURRENT_VER" ]]; then
+    echo "hayase is up-to-date"
+    exit 0
+fi
+
+get_hash() {
+    # $1: URL
+    nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$1")"
+}
+
+replace_hash_in_file() {
+    # $1: file
+    # $2: new hash
+    sed -i "s#hash = \".*\"#hash = \"$2\"#g" "$1"
+}
+
+replace_version_in_file() {
+    # $1: file
+    # $2: new version
+    sed -i "s#version = \".*\";#version = \"$2\";#g" "$1"
+}
+
+HAYASE_LINUX_HASH="$(get_hash "https://github.com/ThaUnknown/miru/releases/download/v${HAYASE_LATEST_VER}/linux-hayase-${HAYASE_LATEST_VER}-linux.AppImage")"
+HAYASE_DARWIN_HASH="$(get_hash "https://github.com/ThaUnknown/miru/releases/download/v${HAYASE_LATEST_VER}/mac-hayase-${HAYASE_LATEST_VER}-mac.dmg")"
+
+replace_hash_in_file "$LINUX_NIX" "$HAYASE_LINUX_HASH"
+replace_hash_in_file "$DARWIN_NIX" "$HAYASE_DARWIN_HASH"
+
+replace_version_in_file "$PACKAGE_NIX" "$HAYASE_LATEST_VER"
diff --git a/pkgs/by-name/mi/miru/darwin.nix b/pkgs/by-name/mi/miru/darwin.nix
deleted file mode 100644
index 42aabead4c49..000000000000
--- a/pkgs/by-name/mi/miru/darwin.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  stdenvNoCC,
-  fetchurl,
-  unzip,
-  makeWrapper,
-
-  pname,
-  version,
-  meta,
-  passthru,
-}:
-stdenvNoCC.mkDerivation rec {
-  inherit
-    pname
-    version
-    meta
-    passthru
-    ;
-
-  src = fetchurl {
-    url = "https://github.com/ThaUnknown/miru/releases/download/v${version}/mac-Miru-${version}-mac.zip";
-    hash = "sha256-V4Vo9fuQ0X7Q6CBM7Akh3+MrgQOBgCuC41khFatYWi4=";
-  };
-
-  sourceRoot = ".";
-
-  nativeBuildInputs = [
-    unzip
-    makeWrapper
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/{bin,Applications}
-    cp -r Miru.app $out/Applications/
-    makeWrapper $out/Applications/Miru.app/Contents/MacOS/Miru $out/bin/miru
-    runHook postInstall
-  '';
-}
diff --git a/pkgs/by-name/mi/miru/linux.nix b/pkgs/by-name/mi/miru/linux.nix
deleted file mode 100644
index b04d2df6b219..000000000000
--- a/pkgs/by-name/mi/miru/linux.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  fetchurl,
-  makeWrapper,
-  appimageTools,
-
-  pname,
-  version,
-  meta,
-  passthru,
-}:
-
-appimageTools.wrapType2 rec {
-  inherit
-    pname
-    version
-    meta
-    passthru
-    ;
-
-  src = fetchurl {
-    url = "https://github.com/ThaUnknown/miru/releases/download/v${version}/linux-Miru-${version}.AppImage";
-    name = "${pname}-${version}.AppImage";
-    hash = "sha256-nLPqEI6u5NNQ/kPbXRWPG0pIwutKNK2J8JeTPN6wHlg=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  extraInstallCommands =
-    let
-      contents = appimageTools.extractType2 { inherit pname version src; };
-    in
-    ''
-      mkdir -p "$out/share/applications"
-      mkdir -p "$out/share/lib/miru"
-      cp -r ${contents}/{locales,resources} "$out/share/lib/miru"
-      cp -r ${contents}/usr/* "$out"
-      cp "${contents}/${pname}.desktop" "$out/share/applications/"
-      # https://github.com/ThaUnknown/miru/issues/562
-      # Miru does not work under wayland currently, so force it to use X11
-      wrapProgram $out/bin/miru --set ELECTRON_OZONE_PLATFORM_HINT x11
-      substituteInPlace $out/share/applications/${pname}.desktop --replace 'Exec=AppRun' 'Exec=${pname}'
-    '';
-}
diff --git a/pkgs/by-name/mi/miru/package.nix b/pkgs/by-name/mi/miru/package.nix
deleted file mode 100644
index 3141c48afca0..000000000000
--- a/pkgs/by-name/mi/miru/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  stdenv,
-  lib,
-  callPackage,
-}:
-let
-  pname = "miru";
-  version = "5.5.10";
-  meta = {
-    description = "Stream anime torrents, real-time with no waiting for downloads";
-    homepage = "https://miru.watch";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      d4ilyrun
-      matteopacini
-    ];
-    mainProgram = "miru";
-
-    platforms = [ "x86_64-linux" ] ++ lib.platforms.darwin;
-    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-
-    longDescription = ''
-      A pure JS BitTorrent streaming environment, with a built-in list manager.
-      Imagine qBit + Taiga + MPV, all in a single package, but streamed real-time.
-      Completely ad free with no tracking/data collection.
-
-      This app is meant to feel look, work and perform like a streaming website/app,
-      while providing all the advantages of torrenting, like file downloads,
-      higher download speeds, better video quality and quicker releases.
-
-      Unlike qBit's sequential, seeking into undownloaded data will prioritise downloading that data,
-      instead of flat out closing MPV.
-    '';
-  };
-  passthru = {
-    updateScript = ./update.sh;
-  };
-in
-if stdenv.hostPlatform.isDarwin then
-  callPackage ./darwin.nix {
-    inherit
-      pname
-      version
-      meta
-      passthru
-      ;
-  }
-else
-  callPackage ./linux.nix {
-    inherit
-      pname
-      version
-      meta
-      passthru
-      ;
-  }
diff --git a/pkgs/by-name/mi/miru/update.sh b/pkgs/by-name/mi/miru/update.sh
deleted file mode 100755
index e2d2cba736a6..000000000000
--- a/pkgs/by-name/mi/miru/update.sh
+++ /dev/null
@@ -1,52 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq gnused
-
-set -euo pipefail
-
-ROOT="$(dirname "$(readlink -f "$0")")"
-if [[ ! "$(basename $ROOT)" == "miru" || ! -f "$ROOT/package.nix" ]]; then
-    echo "error: Not in the miru folder" >&2
-    exit 1
-fi
-
-PACKAGE_NIX="$ROOT/package.nix"
-LINUX_NIX="$ROOT/linux.nix"
-DARWIN_NIX="$ROOT/darwin.nix"
-
-MIRU_LATEST_VER="$(curl -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/ThaUnknown/miru/releases/latest" | jq -r .tag_name | sed 's/^v//')"
-MIRU_CURRENT_VER="$(grep -oP 'version = "\K[^"]+' "$PACKAGE_NIX")"
-
-if [[ "$MIRU_LATEST_VER" == "null" ]]; then
-    echo "error: could not fetch miru latest version from GitHub API" >&2
-    exit 1
-fi
-
-if [[ "$MIRU_LATEST_VER" == "$MIRU_CURRENT_VER" ]]; then
-    echo "miru is up-to-date"
-    exit 0
-fi
-
-get_hash() {
-    # $1: URL
-    nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$1")"
-}
-
-replace_hash_in_file() {
-    # $1: file
-    # $2: new hash
-    sed -i "s#hash = \".*\"#hash = \"$2\"#g" "$1"
-}
-
-replace_version_in_file() {
-    # $1: file
-    # $2: new version
-    sed -i "s#version = \".*\";#version = \"$2\";#g" "$1"
-}
-
-MIRU_LINUX_HASH="$(get_hash "https://github.com/ThaUnknown/miru/releases/download/v${MIRU_LATEST_VER}/linux-Miru-${MIRU_LATEST_VER}.AppImage")"
-MIRU_DARWIN_HASH="$(get_hash "https://github.com/ThaUnknown/miru/releases/download/v${MIRU_LATEST_VER}/mac-Miru-${MIRU_LATEST_VER}-mac.zip")"
-
-replace_hash_in_file "$LINUX_NIX" "$MIRU_LINUX_HASH"
-replace_hash_in_file "$DARWIN_NIX" "$MIRU_DARWIN_HASH"
-
-replace_version_in_file "$PACKAGE_NIX" "$MIRU_LATEST_VER"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index fd2041c53b25..08b4067d61b5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1266,6 +1266,7 @@ mapAliases {
   minetestserver = luanti-server; # Added 2024-11-11
   minetest-touch = luanti-client; # Added 2024-08-12
   minizip2 = pkgs.minizip-ng; # Added 2022-12-28
+  miru = lib.warnOnInstantiate "'miru' has been renamed to 'hayase'" hayase; # Added 2025-06-15
   mmsd = throw "'mmsd' has been removed due to being unmaintained upstream. Consider using 'mmsd-tng' instead"; # Added 2025-06-07
   mod_dnssd = throw "'mod_dnssd' has been renamed to/replaced by 'apacheHttpdPackages.mod_dnssd'"; # Converted to throw 2024-10-17
   mod_fastcgi = throw "'mod_fastcgi' has been renamed to/replaced by 'apacheHttpdPackages.mod_fastcgi'"; # Converted to throw 2024-10-17
