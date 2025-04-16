From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop-source: rename to signal-desktop
Date: Wed, 16 Apr 2025 12:53:56 +0000
Message-ID: <399198.patch.e9d0f34404f8@nixpkgs.nixlore.dev>
In-Reply-To: <399198@nixpkgs.nixlore.dev>
References: <399198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399198/commits/e9d0f34404f83e300aea35700a6e0e184a068f96
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This effectively migrates users of the `signal-desktop` attribute to the
from-source build.

We confirmed the from source build is also able to parse state produced
by the binary version (not just with pretty empty state, but also bigger
states with more historical data).

Rename the binary variant to `signal-desktop-bin`, consistent with how
this is handled in other places in nixpkgs. Also update the pname to
reflect that.
---
 doc/release-notes/rl-2505.section.md          |   2 +
 .../by-name/si/signal-desktop-bin/generic.nix |   2 +-
 .../signal-desktop-aarch64.nix                |   2 +-
 .../signal-desktop-darwin.nix                 |   2 +-
 .../si/signal-desktop-bin/signal-desktop.nix  |   2 +-
 pkgs/by-name/si/signal-desktop-bin/update.sh  |   6 +-
 .../signal-desktop-source/libsignal-node.nix  |  86 -----
 .../si/signal-desktop-source/package.nix      | 279 --------------
 .../replace-apple-emoji-with-noto-emoji.patch | 146 -------
 .../si/signal-desktop-source/ringrtc.nix      |  45 ---
 .../signal-sqlcipher.nix                      |  74 ----
 .../si/signal-desktop-source/update.sh        |  64 ---
 .../signal-desktop-source/webrtc-sources.json | 364 ------------------
 .../si/signal-desktop-source/webrtc.nix       |  79 ----
 .../si/signal-desktop/libsignal-node.nix      |  86 +++++
 pkgs/by-name/si/signal-desktop/package.nix    | 279 ++++++++++++++
 .../replace-apple-emoji-with-noto-emoji.patch | 146 +++++++
 pkgs/by-name/si/signal-desktop/ringrtc.nix    |  45 +++
 .../si/signal-desktop/signal-sqlcipher.nix    |  74 ++++
 pkgs/by-name/si/signal-desktop/update.sh      |  64 +++
 .../si/signal-desktop/webrtc-sources.json     | 364 ++++++++++++++++++
 pkgs/by-name/si/signal-desktop/webrtc.nix     |  79 ++++
 pkgs/top-level/aliases.nix                    |   2 +-
 23 files changed, 1147 insertions(+), 1145 deletions(-)
 delete mode 100644 pkgs/by-name/si/signal-desktop-source/libsignal-node.nix
 delete mode 100644 pkgs/by-name/si/signal-desktop-source/package.nix
 delete mode 100644 pkgs/by-name/si/signal-desktop-source/replace-apple-emoji-with-noto-emoji.patch
 delete mode 100644 pkgs/by-name/si/signal-desktop-source/ringrtc.nix
 delete mode 100644 pkgs/by-name/si/signal-desktop-source/signal-sqlcipher.nix
 delete mode 100755 pkgs/by-name/si/signal-desktop-source/update.sh
 delete mode 100644 pkgs/by-name/si/signal-desktop-source/webrtc-sources.json
 delete mode 100644 pkgs/by-name/si/signal-desktop-source/webrtc.nix
 create mode 100644 pkgs/by-name/si/signal-desktop/libsignal-node.nix
 create mode 100644 pkgs/by-name/si/signal-desktop/package.nix
 create mode 100644 pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
 create mode 100644 pkgs/by-name/si/signal-desktop/ringrtc.nix
 create mode 100644 pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
 create mode 100755 pkgs/by-name/si/signal-desktop/update.sh
 create mode 100644 pkgs/by-name/si/signal-desktop/webrtc-sources.json
 create mode 100644 pkgs/by-name/si/signal-desktop/webrtc.nix

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index 428adcd4d562..c7ec7814360b 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -353,6 +353,8 @@
 
 - In `dovecot` package removed hard coding path to module directory.
 
+- `signal-desktop` has been migrated to a from source build. No state migration is necessary. In case there's no working source build available (like on Darwin), the the binary build is still available at `signal-desktop-bin`.
+
 - `ddclient` was updated from 3.11.2 to 4.0.0 [Release notes](https://github.com/ddclient/ddclient/releases/tag/v4.0.0)
 
 ### NexusMods.App upgraded {#sec-nixpkgs-release-25.05-incompatibilities-nexusmods-app-upgraded}
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 9478ac430f02..ea6e150ef94d 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -280,7 +280,7 @@ stdenv.mkDerivation rec {
       emily
       Gliczy
     ];
-    mainProgram = pname;
+    mainProgram = "signal-desktop";
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
diff --git a/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64.nix b/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64.nix
index 9280347b8965..181b6d7b53b4 100644
--- a/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/signal-desktop-aarch64.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 callPackage ./generic.nix { } {
-  pname = "signal-desktop";
+  pname = "signal-desktop-bin";
   version = "7.47.0-1";
 
   libdir = "usr/lib64/signal-desktop";
diff --git a/pkgs/by-name/si/signal-desktop-bin/signal-desktop-darwin.nix b/pkgs/by-name/si/signal-desktop-bin/signal-desktop-darwin.nix
index b0ab336efd86..046a290cdf1e 100644
--- a/pkgs/by-name/si/signal-desktop-bin/signal-desktop-darwin.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/signal-desktop-darwin.nix
@@ -5,7 +5,7 @@
   _7zz,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  pname = "signal-desktop";
+  pname = "signal-desktop-bin";
   version = "7.47.0";
 
   src = fetchurl {
diff --git a/pkgs/by-name/si/signal-desktop-bin/signal-desktop.nix b/pkgs/by-name/si/signal-desktop-bin/signal-desktop.nix
index 3f64c17b254a..a92b85e3db07 100644
--- a/pkgs/by-name/si/signal-desktop-bin/signal-desktop.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/signal-desktop.nix
@@ -1,6 +1,6 @@
 { callPackage }:
 callPackage ./generic.nix { } rec {
-  pname = "signal-desktop";
+  pname = "signal-desktop-bin";
   version = "7.47.0";
 
   libdir = "opt/Signal";
diff --git a/pkgs/by-name/si/signal-desktop-bin/update.sh b/pkgs/by-name/si/signal-desktop-bin/update.sh
index dc2c6864cec6..cca3e29ae12c 100755
--- a/pkgs/by-name/si/signal-desktop-bin/update.sh
+++ b/pkgs/by-name/si/signal-desktop-bin/update.sh
@@ -17,17 +17,17 @@ latestBuildAarch64=$(jq '.id' <<< $latestBuildInfoAarch64)
 latestVersionAarch64=$(jq -r '.source_package.version' <<< $latestBuildInfoAarch64)
 
 echo "Updating signal-desktop for x86_64-linux"
-update-source-version signal-desktop "$latestVersion" \
+update-source-version signal-desktop-bin "$latestVersion" \
   --system=x86_64-linux \
   --file="$SCRIPT_DIR/signal-desktop.nix"
 
 echo "Updating signal-desktop for aarch64-linux"
-update-source-version signal-desktop "$latestVersionAarch64" "" \
+update-source-version signal-desktop-bin "$latestVersionAarch64" "" \
   "https://download.copr.fedorainfracloud.org/results/useidel/signal-desktop/fedora-42-aarch64/$(printf "%08d" $latestBuildAarch64)-signal-desktop/signal-desktop-$latestVersionAarch64.fc42.aarch64.rpm" \
   --system=aarch64-linux \
   --file="$SCRIPT_DIR/signal-desktop-aarch64.nix"
 
 echo "Updating signal-desktop for darwin"
-update-source-version signal-desktop "$latestVersion" \
+update-source-version signal-desktop-bin "$latestVersion" \
   --system=aarch64-darwin \
   --file="$SCRIPT_DIR/signal-desktop-darwin.nix"
diff --git a/pkgs/by-name/si/signal-desktop-source/libsignal-node.nix b/pkgs/by-name/si/signal-desktop-source/libsignal-node.nix
deleted file mode 100644
index a1d45fe6a3d0..000000000000
--- a/pkgs/by-name/si/signal-desktop-source/libsignal-node.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  stdenv,
-  rustPlatform,
-  fetchNpmDeps,
-  npmHooks,
-  protobuf,
-  clang,
-  gitMinimal,
-  cmake,
-  boringssl,
-  runCommand,
-  fetchFromGitHub,
-  python3,
-  nodejs,
-}:
-let
-  # boring-sys expects the static libraries in build/ instead of lib/
-  boringssl-wrapper = runCommand "boringssl-wrapper" { } ''
-    mkdir $out
-    cd $out
-    ln -s ${boringssl.out}/lib build
-    ln -s ${boringssl.dev}/include include
-  '';
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "libsignal-node";
-  version = "0.67.4";
-
-  src = fetchFromGitHub {
-    owner = "signalapp";
-    repo = "libsignal";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-s7vTzAOWKvGCkrWcxDcKptsmxvW5VxrF5X9Vfkjj1jA=";
-  };
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-wxBbq4WtqzHbdro+tm2hU6JVwTgC2X/Cx9po+ndgECg=";
-
-  npmRoot = "node";
-  npmDeps = fetchNpmDeps {
-    name = "${finalAttrs.pname}-npm-deps";
-    inherit (finalAttrs) version src;
-    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
-    hash = "sha256-GJTNuVK1YGDpx89fF6hXXd+/fEqnFMG5FgJUJhp6344=";
-  };
-
-  nativeBuildInputs = [
-    python3
-    protobuf
-    nodejs
-    clang
-    gitMinimal
-    cmake
-    npmHooks.npmConfigHook
-    rustPlatform.bindgenHook
-  ];
-  env.BORING_BSSL_PATH = "${boringssl-wrapper}";
-  env.NIX_LDFLAGS = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
-
-  patchPhase = ''
-    runHook prePatch
-
-    substituteInPlace node/binding.gyp \
-      --replace-fail "'--out-dir', '<(PRODUCT_DIR)/'," \
-                     "'--out-dir', '$out/lib/<(NODE_OS_NAME)-<(target_arch)/'," \
-      --replace-fail "'target_name': 'libsignal_client_<(NODE_OS_NAME)_<(target_arch).node'," \
-                     "'target_name': '@signalapp+libsignal-client',"
-
-    substituteInPlace node/build_node_bridge.py \
-      --replace-fail "dst_base = 'libsignal_client_%s_%s' % (node_os_name, node_arch)" \
-                     "dst_base = '@signalapp+libsignal-client'"
-
-    runHook postPatch
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    pushd node
-    npx node-gyp rebuild
-    popd
-
-    runHook postBuild
-  '';
-
-  dontCargoInstall = true;
-})
diff --git a/pkgs/by-name/si/signal-desktop-source/package.nix b/pkgs/by-name/si/signal-desktop-source/package.nix
deleted file mode 100644
index 0d8cdef5eaac..000000000000
--- a/pkgs/by-name/si/signal-desktop-source/package.nix
+++ /dev/null
@@ -1,279 +0,0 @@
-{
-  stdenv,
-  lib,
-  nodejs_22,
-  pnpm_10,
-  electron_35,
-  python3,
-  makeWrapper,
-  callPackage,
-  fetchFromGitHub,
-  jq,
-  makeDesktopItem,
-  copyDesktopItems,
-  replaceVars,
-  noto-fonts-color-emoji,
-  nixosTests,
-  withAppleEmojis ? false,
-}:
-let
-  nodejs = nodejs_22;
-  pnpm = pnpm_10.override { inherit nodejs; };
-  electron = electron_35;
-
-  nodeOS =
-    {
-      "linux" = "linux";
-      "darwin" = "darwin";
-    }
-    .${stdenv.hostPlatform.parsed.kernel.name}
-      or (throw "unsupported platform ${stdenv.hostPlatform.parsed.kernel.name}");
-
-  nodeArch =
-    {
-      # https://nodejs.org/api/os.html#osarch
-      "x86_64" = "x64";
-      "aarch64" = "arm64";
-    }
-    .${stdenv.hostPlatform.parsed.cpu.name}
-      or (throw "unsupported platform ${stdenv.hostPlatform.parsed.cpu.name}");
-
-  libsignal-node = callPackage ./libsignal-node.nix { inherit nodejs; };
-  signal-sqlcipher = callPackage ./signal-sqlcipher.nix { inherit pnpm nodejs; };
-
-  webrtc = callPackage ./webrtc.nix { };
-  ringrtc = callPackage ./ringrtc.nix { inherit webrtc; };
-
-  # Noto Color Emoji PNG files for emoji replacement; see below.
-  noto-fonts-color-emoji-png = noto-fonts-color-emoji.overrideAttrs (prevAttrs: {
-    pname = "noto-fonts-color-emoji-png";
-
-    # The build produces 136×128 PNGs by default for arcane font
-    # reasons, but we want square PNGs.
-    buildFlags = prevAttrs.buildFlags or [ ] ++ [ "BODY_DIMENSIONS=128x128" ];
-
-    makeTargets = [ "compressed" ];
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/share
-      mv build/compressed_pngs $out/share/noto-fonts-color-emoji-png
-      python3 add_aliases.py --srcdir=$out/share/noto-fonts-color-emoji-png
-
-      runHook postInstall
-    '';
-  });
-
-  version = "7.50.0";
-
-  src = fetchFromGitHub {
-    owner = "signalapp";
-    repo = "Signal-Desktop";
-    tag = "v${version}";
-    hash = "sha256-APdwETadRIQRJ/Wdxqnr2R5H/7Qqbacpp+SV16jesDw=";
-  };
-
-  sticker-creator = stdenv.mkDerivation (finalAttrs: {
-    pname = "signal-desktop-sticker-creator";
-    inherit version;
-    src = src + "/sticker-creator";
-
-    pnpmDeps = pnpm.fetchDeps {
-      inherit (finalAttrs) pname src version;
-      hash = "sha256-TuPyRVNFIlR0A4YHMpQsQ6m+lm2fsp79FzQ1P5qqjIc=";
-    };
-
-    nativeBuildInputs = [
-      nodejs
-      pnpm.configHook
-    ];
-
-    buildPhase = ''
-      runHook preBuild
-      pnpm run build
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      cp -r dist $out
-      runHook postInstall
-    '';
-  });
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "signal-desktop-source";
-  inherit src version;
-
-  nativeBuildInputs = [
-    nodejs
-    pnpm.configHook
-    makeWrapper
-    copyDesktopItems
-    python3
-    jq
-  ];
-  buildInputs = (lib.optional (!withAppleEmojis) noto-fonts-color-emoji-png);
-
-  patches = lib.optional (!withAppleEmojis) (
-    replaceVars ./replace-apple-emoji-with-noto-emoji.patch {
-      noto-emoji-pngs = "${noto-fonts-color-emoji-png}/share/noto-fonts-color-emoji-png";
-    }
-  );
-
-  pnpmDeps = pnpm.fetchDeps {
-    inherit (finalAttrs)
-      pname
-      version
-      src
-      patches
-      ;
-    hash =
-      if withAppleEmojis then
-        "sha256-BcKHVMrD8b9u/5hNtAY5V2vjTVHItob0EG89soFSwa4="
-      else
-        "sha256-GdeCIUV0aTwnEV55/RnpESDBrkpcVVa+1XhUmUIgBPU=";
-  };
-
-  env = {
-    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-    SIGNAL_ENV = "production";
-    SOURCE_DATE_EPOCH = 1744232207;
-  };
-
-  preBuild = ''
-    if [ "`jq -r '.engines.node' < package.json | head -c 2`" != `head -c 2 <<< "${nodejs.version}"` ]
-    then
-      die "nodejs version mismatch"
-    fi
-
-    if [ "`jq -r '.devDependencies.electron' < package.json | head -c 2`" != `head -c 2 <<< "${electron.version}"` ]
-    then
-      die "electron version mismatch"
-    fi
-
-    if [ "`jq -r '.dependencies."@signalapp/libsignal-client"' < package.json`" != "${libsignal-node.version}" ]
-    then
-      die "libsignal-client version mismatch"
-    fi
-
-    if [ "`jq -r '.dependencies."@signalapp/sqlcipher"' < package.json`" != "${signal-sqlcipher.version}" ]
-    then
-      die "signal-sqlcipher version mismatch"
-    fi
-
-    if [ "`jq -r '.dependencies."@signalapp/ringrtc"' < package.json`" != "${ringrtc.version}" ]
-    then
-      die "ringrtc version mismatch"
-    fi
-
-    mkdir -p node_modules/@signalapp/ringrtc/build
-    install -D ${ringrtc}/lib/libringrtc${stdenv.hostPlatform.extensions.library} \
-      node_modules/@signalapp/ringrtc/build/${nodeOS}/libringrtc-${nodeArch}.node
-
-    rm -fr node_modules/@signalapp/libsignal-client/prebuilds
-    cp -r ${libsignal-node}/lib node_modules/@signalapp/libsignal-client/prebuilds
-
-    rm -fr node_modules/@signalapp/sqlcipher
-    cp -r ${signal-sqlcipher} node_modules/@signalapp/sqlcipher
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    export npm_config_nodedir=${electron.headers}
-    cp -r ${electron.dist} electron-dist
-    chmod -R u+w electron-dist
-    cp -r ${sticker-creator} sticker-creator/dist
-
-    pnpm run generate
-    pnpm exec electron-builder \
-      --dir \
-      --config.extraMetadata.environment=$SIGNAL_ENV \
-      -c.electronDist=electron-dist \
-      -c.electronVersion=${electron.version}
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/
-    cp -r dist/*-unpacked/resources $out/share/signal-desktop
-
-    for icon in build/icons/png/*
-    do
-      install -Dm644 $icon $out/share/icons/hicolor/`basename ''${icon%.png}`/apps/signal-desktop.png
-    done
-
-    makeWrapper '${lib.getExe electron}' "$out/bin/signal-desktop" \
-      --add-flags "$out/share/signal-desktop/app.asar" \
-      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = finalAttrs.pname;
-      desktopName = "Signal";
-      exec = "${finalAttrs.meta.mainProgram} %U";
-      type = "Application";
-      terminal = false;
-      icon = "signal-desktop";
-      comment = "Private messaging from your desktop";
-      startupWMClass = "signal";
-      mimeTypes = [
-        "x-scheme-handler/sgnl"
-        "x-scheme-handler/signalcaptcha"
-      ];
-      categories = [
-        "Network"
-        "InstantMessaging"
-        "Chat"
-      ];
-    })
-  ];
-
-  passthru = {
-    inherit
-      libsignal-node
-      ringrtc
-      webrtc
-      sticker-creator
-      signal-sqlcipher
-      ;
-    tests.application-launch = nixosTests.signal-desktop;
-    updateScript.command = [ ./update.sh ];
-  };
-
-  meta = {
-    description = "Private, simple, and secure messenger (nixpkgs build)";
-    longDescription = ''
-      Signal Desktop is an Electron application that links with your
-      "Signal Android" or "Signal iOS" app.
-    '';
-    homepage = "https://signal.org/";
-    changelog = "https://github.com/signalapp/Signal-Desktop/releases/tag/v${finalAttrs.version}";
-    license =
-      with lib.licenses;
-      [
-        agpl3Only
-
-        # Various npm packages
-        free
-      ]
-      ++ lib.optional withAppleEmojis unfree;
-    maintainers = with lib.maintainers; [
-      marcin-serwin
-    ];
-    mainProgram = "signal-desktop";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-  };
-})
diff --git a/pkgs/by-name/si/signal-desktop-source/replace-apple-emoji-with-noto-emoji.patch b/pkgs/by-name/si/signal-desktop-source/replace-apple-emoji-with-noto-emoji.patch
deleted file mode 100644
index 5d235dc80041..000000000000
--- a/pkgs/by-name/si/signal-desktop-source/replace-apple-emoji-with-noto-emoji.patch
+++ /dev/null
@@ -1,146 +0,0 @@
-diff --git a/ACKNOWLEDGMENTS.md b/ACKNOWLEDGMENTS.md
-index 2c963f1..96edd02 100644
---- a/ACKNOWLEDGMENTS.md
-+++ b/ACKNOWLEDGMENTS.md
-@@ -1636,30 +1636,6 @@ Signal Desktop makes use of the following open source projects.
-     OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
-     SOFTWARE.
- 
--## emoji-datasource-apple
--
--    The MIT License (MIT)
--
--    Copyright (c) 2013 Cal Henderson
--
--    Permission is hereby granted, free of charge, to any person obtaining a copy
--    of this software and associated documentation files (the "Software"), to deal
--    in the Software without restriction, including without limitation the rights
--    to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
--    copies of the Software, and to permit persons to whom the Software is
--    furnished to do so, subject to the following conditions:
--
--    The above copyright notice and this permission notice shall be included in all
--    copies or substantial portions of the Software.
--
--    THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
--    IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
--    FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
--    AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
--    LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
--    OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
--    SOFTWARE.
--
- ## emoji-regex
- 
-     Copyright Mathias Bynens <https://mathiasbynens.be/>
-diff --git a/app/protocol_filter.ts b/app/protocol_filter.ts
-index 68dceea..4b35bb1 100644
---- a/app/protocol_filter.ts
-+++ b/app/protocol_filter.ts
-@@ -59,6 +59,7 @@ function _createFileHandler({
-   const allowedRoots = [
-     userDataPath,
-     installPath,
-+    "@noto-emoji-pngs@",
-     getAvatarsPath(userDataPath),
-     getBadgesPath(userDataPath),
-     getDraftPath(userDataPath),
-diff --git a/package.json b/package.json
-index 5755fec..86125ba 100644
---- a/package.json
-+++ b/package.json
-@@ -137,7 +137,6 @@
-     "dashdash": "2.0.0",
-     "direction": "1.0.4",
-     "emoji-datasource": "15.1.2",
--    "emoji-datasource-apple": "15.1.2",
-     "emoji-regex": "10.4.0",
-     "encoding": "0.1.13",
-     "fabric": "4.6.0",
-@@ -649,4 +648,4 @@
-       "sticker-creator/dist/**"
-     ]
-   }
--}
-+}
-\ No newline at end of file
-diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
-index f04b2b1..070fa0f 100644
---- a/pnpm-lock.yaml
-+++ b/pnpm-lock.yaml
-@@ -184,9 +184,6 @@ importers:
-       emoji-datasource:
-         specifier: 15.1.2
-         version: 15.1.2
--      emoji-datasource-apple:
--        specifier: 15.1.2
--        version: 15.1.2
-       emoji-regex:
-         specifier: 10.4.0
-         version: 10.4.0
-@@ -4817,9 +4814,6 @@ packages:
-     resolution: {integrity: sha512-DeWwawk6r5yR9jFgnDKYt4sLS0LmHJJi3ZOnb5/JdbYwj3nW+FxQnHIjhBKz8YLC7oRNPVM9NQ47I3CVx34eqQ==}
-     engines: {node: '>=12'}
- 
--  emoji-datasource-apple@15.1.2:
--    resolution: {integrity: sha512-32UZTK36x4DlvgD1smkmBlKmmJH7qUr5Qut4U/on2uQLGqNXGbZiheq6/LEA8xRQEUrmNrGEy25wpEI6wvYmTg==}
--
-   emoji-datasource@15.1.2:
-     resolution: {integrity: sha512-tXAqGsrDVhgCRpFePtaD9P4Z8Ro2SUQSL/4MIJBG0SxqQJaMslEbin8J53OaFwEBu6e7JxFaIF6s4mw9+8acAQ==}
- 
-@@ -14990,8 +14984,6 @@ snapshots:
- 
-   emittery@0.13.1: {}
- 
--  emoji-datasource-apple@15.1.2: {}
--
-   emoji-datasource@15.1.2: {}
- 
-   emoji-regex@10.4.0: {}
-diff --git a/stylesheets/components/fun/FunEmoji.scss b/stylesheets/components/fun/FunEmoji.scss
-index 78c7563..83d196c 100644
---- a/stylesheets/components/fun/FunEmoji.scss
-+++ b/stylesheets/components/fun/FunEmoji.scss
-@@ -5,19 +5,9 @@
- $emoji-sprite-sheet-grid-item-count: 62;
- 
- @mixin emoji-sprite($sheet, $margin, $scale) {
--  $size: calc($sheet * 1px * $scale);
--  $margin-start: calc($margin * $scale);
--  $margin-end: calc($margin * $scale);
--  $size-outer: calc($size + $margin-start + $margin-end);
--  $image: url('../images/emoji-sheet-#{$sheet}.webp');
--  background-image: $image;
--  background-size: calc($size-outer * $emoji-sprite-sheet-grid-item-count);
--  background-position-x: calc(
--    var(--fun-emoji-sheet-x) * ($size-outer * -1) + ($margin-start * -1)
--  );
--  background-position-y: calc(
--    var(--fun-emoji-sheet-y) * ($size-outer * -1) + ($margin-start * -1)
--  );
-+  background-image: var(--fun-emoji-jumbo-image);
-+  background-size: contain;
-+  background-position: center;
-   background-repeat: no-repeat;
- }
- 
-diff --git a/ts/components/fun/FunEmoji.tsx b/ts/components/fun/FunEmoji.tsx
-index 08785e8..d25b868 100644
---- a/ts/components/fun/FunEmoji.tsx
-+++ b/ts/components/fun/FunEmoji.tsx
-@@ -10,7 +10,14 @@ export const FUN_STATIC_EMOJI_CLASS = 'FunStaticEmoji';
- export const FUN_INLINE_EMOJI_CLASS = 'FunInlineEmoji';
- 
- function getEmojiJumboUrl(emoji: EmojiVariantData): string {
--  return `emoji://jumbo?emoji=${encodeURIComponent(emoji.value)}`;
-+  const emojiToNotoName = (emoji: string): string =>
-+    `emoji_u${
-+      [...emoji]
-+        .filter(c => c != "\ufe0f")
-+        .map(c => c.codePointAt(0)?.toString(16).padStart(4, "0"))
-+        .join("_")
-+    }.png`;
-+  return `file://@noto-emoji-pngs@/${emojiToNotoName(emoji.value)}`;
- }
- 
- export type FunStaticEmojiSize =
diff --git a/pkgs/by-name/si/signal-desktop-source/ringrtc.nix b/pkgs/by-name/si/signal-desktop-source/ringrtc.nix
deleted file mode 100644
index 399ef7f00e75..000000000000
--- a/pkgs/by-name/si/signal-desktop-source/ringrtc.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  rustPlatform,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  protobuf,
-  webrtc,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "ringrtc";
-  version = "2.50.3";
-
-  src = fetchFromGitHub {
-    owner = "signalapp";
-    repo = "ringrtc";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-EuryWZMMTkrDPheVv0wBsH+zL3LylxSSPS+nNnn3cmM=";
-  };
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-/c+tpTh5X05HLqAHsA/YvWxqy7TSUy49g6OtIQg+rMs=";
-
-  cargoBuildFlags = [
-    "-p"
-    "ringrtc"
-    "--features"
-    "electron"
-  ];
-  doCheck = false;
-
-  nativeBuildInputs = [
-    protobuf
-    cmake
-  ];
-  buildInputs = [
-    webrtc
-  ];
-
-  meta = {
-    homepage = "https://github.com/signalapp/ringrtc";
-    description = "RingRTC library used by Signal";
-    license = lib.licenses.agpl3Only;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/si/signal-desktop-source/signal-sqlcipher.nix b/pkgs/by-name/si/signal-desktop-source/signal-sqlcipher.nix
deleted file mode 100644
index 37ebead94a60..000000000000
--- a/pkgs/by-name/si/signal-desktop-source/signal-sqlcipher.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  pnpm,
-  nodejs,
-  rustPlatform,
-  cargo,
-  dump_syms,
-  python3,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "node-sqlcipher";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "signalapp";
-    repo = "node-sqlcipher";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-fuChNio2iWYuxIj40jW1lJCZItnQKrzX7m1gJeeajvs=";
-  };
-
-  pnpmDeps = pnpm.fetchDeps {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-regaYG+SDvIgdnHQVR1GG1A1FSBXpzFfLuyTEdMt1kQ=";
-  };
-
-  cargoRoot = "deps/extension";
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    name = "sqlcipher-signal-exentsion";
-    inherit (finalAttrs) src cargoRoot;
-    hash = "sha256-qT4HM/FRL8qugKKNlMYM/0zgUsC6cDOa9fgd1d4VIrc=";
-  };
-
-  nativeBuildInputs = [
-    nodejs
-    pnpm.configHook
-    rustPlatform.cargoSetupHook
-    cargo
-    dump_syms
-    python3
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    export npm_config_nodedir=${nodejs}
-    pnpm run prebuildify
-    pnpm run build
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    cp -r dist $out
-    cp -r prebuilds $out
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Fast N-API-based Node.js addon wrapping sqlcipher and FTS5 segmenting APIs";
-    homepage = "https://github.com/signalapp/node-sqlcipher/tree/main";
-    license = with lib.licenses; [
-      agpl3Only
-
-      # deps/sqlcipher
-      bsd3
-    ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/si/signal-desktop-source/update.sh b/pkgs/by-name/si/signal-desktop-source/update.sh
deleted file mode 100755
index 4614a7222861..000000000000
--- a/pkgs/by-name/si/signal-desktop-source/update.sh
+++ /dev/null
@@ -1,64 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p bash nix-update common-updater-scripts curl coreutils jq gclient2nix
-
-set -ex
-
-SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
-
-curl_github() {
-  curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "$@"
-}
-
-releaseInfo="`curl_github \
-  "https://api.github.com/repos/signalapp/Signal-Desktop/releases/latest"`"
-
-releaseTag="`jq -r ".tag_name" <<< $releaseInfo`"
-releaseDate="`jq -r ".created_at" <<< $releaseInfo`"
-releaseEpoch=`date -d $releaseDate +%s`
-
-packageJson="`curl_github "https://raw.githubusercontent.com/signalapp/Signal-Desktop/refs/tags/$releaseTag/package.json"`"
-
-latestVersion="`jq -r '.version' <<< $packageJson`"
-nodeVersion="`jq -r '.engines.node' <<< $packageJson | cut -d. -f1`"
-electronVersion="`jq -r '.devDependencies.electron' <<< $packageJson | cut -d. -f1`"
-libsignalClientVersion=`jq -r '.dependencies."@signalapp/libsignal-client"' <<< $packageJson`
-signalSqlcipherVersion=`jq -r '.dependencies."@signalapp/sqlcipher"' <<< $packageJson`
-ringrtcVersion=`jq -r '.dependencies."@signalapp/ringrtc"' <<< $packageJson`
-ringrtcVersionProperties="`curl_github "https://raw.githubusercontent.com/signalapp/ringrtc/refs/tags/v$ringrtcVersion/config/version.properties"`"
-webrtcVersion="`grep --only-matching "^webrtc.version=.*$" <<< $ringrtcVersionProperties | sed "s/webrtc.version=//g"`"
-
-sed -E -i "s/(nodejs_)../\1$nodeVersion/" $SCRIPT_DIR/package.nix
-sed -E -i "s/(electron_)../\1$electronVersion/" $SCRIPT_DIR/package.nix
-sed -E -i "s/(SOURCE_DATE_EPOCH = )[0-9]+/\1$releaseEpoch/" $SCRIPT_DIR/package.nix
-
-sed -E -i "s/(withAppleEmojis \? )false/\1true/" $SCRIPT_DIR/package.nix
-nix-update signal-desktop-source --subpackage sticker-creator --version="$latestVersion"
-sed -E -i "s/(withAppleEmojis \? )true/\1false/" $SCRIPT_DIR/package.nix
-update-source-version signal-desktop-source \
-  --ignore-same-version \
-  --source-key=pnpmDeps
-
-update-source-version signal-desktop-source.libsignal-node \
-  "$libsignalClientVersion"
-update-source-version signal-desktop-source.libsignal-node \
-  --ignore-same-version \
-  --source-key=cargoDeps.vendorStaging
-update-source-version signal-desktop-source.libsignal-node \
-  --ignore-same-version \
-  --source-key=npmDeps
-
-update-source-version signal-desktop-source.signal-sqlcipher \
-  "$signalSqlcipherVersion"
-update-source-version signal-desktop-source.signal-sqlcipher \
-  --ignore-same-version \
-  --source-key=cargoDeps.vendorStaging
-update-source-version signal-desktop-source.signal-sqlcipher \
-  --ignore-same-version \
-  --source-key=pnpmDeps
-
-update-source-version signal-desktop-source.ringrtc "$ringrtcVersion"
-update-source-version signal-desktop-source.ringrtc \
-  --ignore-same-version \
-  --source-key=cargoDeps.vendorStaging
-
-gclient2nix generate "https://github.com/signalapp/webrtc@$webrtcVersion" > $SCRIPT_DIR/webrtc-sources.json
diff --git a/pkgs/by-name/si/signal-desktop-source/webrtc-sources.json b/pkgs/by-name/si/signal-desktop-source/webrtc-sources.json
deleted file mode 100644
index f72ef145f67c..000000000000
--- a/pkgs/by-name/si/signal-desktop-source/webrtc-sources.json
+++ /dev/null
@@ -1,364 +0,0 @@
-{
-    "src": {
-        "args": {
-            "hash": "sha256-xKv606lqGgC27sf5WVPxkVRI5wixmRxQvOs1+pgORxc=",
-            "owner": "signalapp",
-            "repo": "webrtc",
-            "rev": "6834g"
-        },
-        "fetcher": "fetchFromGitHub"
-    },
-    "src/base": {
-        "args": {
-            "hash": "sha256-1e9jieGg8q0jrVkxN5chnslHTVkuul6ZAkaNrphF75s=",
-            "rev": "69f3676cdbd05660c136a6cc3b23383cbabe53d8",
-            "url": "https://chromium.googlesource.com/chromium/src/base"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/build": {
-        "args": {
-            "hash": "sha256-Si7wgZ895XWALVdMLiKoACB8w6H5IUvpKIOdtasfbCs=",
-            "rev": "05874e6c9429039f1747034af61de1fe2ea1ed06",
-            "url": "https://chromium.googlesource.com/chromium/src/build"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/buildtools": {
-        "args": {
-            "hash": "sha256-XbY2NHW5twzMpACa689F0n3Pie2RJOFeu2JNOM1yERM=",
-            "rev": "db0eae9640184fb132061f248f6108771a6ea2d4",
-            "url": "https://chromium.googlesource.com/chromium/src/buildtools"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/ringrtc/opus/src": {
-        "args": {
-            "hash": "sha256-Vztq+Z388Welj2cfChumimfEXtVn4zCcrGBedZFoTmM=",
-            "owner": "xiph",
-            "repo": "opus",
-            "rev": "0e30966b198ad28943799eaf5b3b08100b6f70c3"
-        },
-        "fetcher": "fetchFromGitHub"
-    },
-    "src/testing": {
-        "args": {
-            "hash": "sha256-P8zXemUOv6dpElAW7zmiy6L26nPeQk7R08zqz3Iatls=",
-            "rev": "eac4c18f749488d7232af275405e0e1b67d84cb3",
-            "url": "https://chromium.googlesource.com/chromium/src/testing"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party": {
-        "args": {
-            "hash": "sha256-6Hhx+aLqZgs8/Ykn5YilzsRlqbh48Uj5W5rY5CBMwf8=",
-            "rev": "9d80a193fbfe8e2f2a29be2efeee93de9a826dcb",
-            "url": "https://chromium.googlesource.com/chromium/src/third_party"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/boringssl/src": {
-        "args": {
-            "hash": "sha256-glHy/C18/oHy77IUC9uHaMA9IhbcaO0X/Ek+RoFwZFg=",
-            "rev": "0fa9014d861f024e28fb491ed7b1cfd44103dee7",
-            "url": "https://boringssl.googlesource.com/boringssl.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/breakpad/breakpad": {
-        "args": {
-            "hash": "sha256-kTkwRfaqw5ZCHEvu2YPZ+1vCfekHkY5pY3m9snDN64g=",
-            "rev": "6b0c5b7ee1988a14a4af94564e8ae8bba8a94374",
-            "url": "https://chromium.googlesource.com/breakpad/breakpad.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/catapult": {
-        "args": {
-            "hash": "sha256-SkF+RIIlU8Vl3AmN6kARkLuVz/X5vygNOtGN2K3Sr+M=",
-            "rev": "44791916611acec1cd74c492c7453e46d9b0dbd2",
-            "url": "https://chromium.googlesource.com/catapult.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/ced/src": {
-        "args": {
-            "hash": "sha256-ySG74Rj2i2c/PltEgHVEDq+N8yd9gZmxNktc56zIUiY=",
-            "rev": "ba412eaaacd3186085babcd901679a48863c7dd5",
-            "url": "https://chromium.googlesource.com/external/github.com/google/compact_enc_det.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/clang-format/script": {
-        "args": {
-            "hash": "sha256-whD8isX2ZhLrFzdxHhFP1S/sZDRgyrzLFaVd7OEFqYo=",
-            "rev": "3c0acd2d4e73dd911309d9e970ba09d58bf23a62",
-            "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/clang/tools/clang-format.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/colorama/src": {
-        "args": {
-            "hash": "sha256-6ZTdPYSHdQOLYMSnE+Tp7PgsVTs3U2awGu9Qb4Rg/tk=",
-            "rev": "3de9f013df4b470069d03d250224062e8cf15c49",
-            "url": "https://chromium.googlesource.com/external/colorama.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/crc32c/src": {
-        "args": {
-            "hash": "sha256-KBraGaO5LmmPP+p8RuDogGldbTWdNDK+WzF4Q09keuE=",
-            "rev": "d3d60ac6e0f16780bcfcc825385e1d338801a558",
-            "url": "https://chromium.googlesource.com/external/github.com/google/crc32c.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/dav1d/libdav1d": {
-        "args": {
-            "hash": "sha256-FK3tOLq5NcKQuStY5o8Lv2CXpjYHJm7n+NnyLFMOCxo=",
-            "rev": "389450f61ea0b2057fc9ea393d3065859c4ba7f2",
-            "url": "https://chromium.googlesource.com/external/github.com/videolan/dav1d.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/depot_tools": {
-        "args": {
-            "hash": "sha256-vlBENaVTtbwDJtSswuszcUlx+icZYJeP6ew6MO1cAv0=",
-            "rev": "20b9bdcace7ed561d6a75728c85373503473cb6b",
-            "url": "https://chromium.googlesource.com/chromium/tools/depot_tools.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/ffmpeg": {
-        "args": {
-            "hash": "sha256-j5mpWn4j+U4rRlXbq8okUUXrRKycZkiV+UntiS90ChM=",
-            "rev": "686d6944501a6ee9c849581e3fe343273d4af3f6",
-            "url": "https://chromium.googlesource.com/chromium/third_party/ffmpeg.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/flatbuffers/src": {
-        "args": {
-            "hash": "sha256-tbc45o0MbMvK5XqRUJt5Eg8BU6+TJqlmwFgQhHq6wRM=",
-            "rev": "8db59321d9f02cdffa30126654059c7d02f70c32",
-            "url": "https://chromium.googlesource.com/external/github.com/google/flatbuffers.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/fontconfig/src": {
-        "args": {
-            "hash": "sha256-W5WIgC6A52kY4fNkbsDEa0o+dfd97Rl5NKfgnIRpI00=",
-            "rev": "14d466b30a8ab4a9d789977ed94f2c30e7209267",
-            "url": "https://chromium.googlesource.com/external/fontconfig.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/freetype/src": {
-        "args": {
-            "hash": "sha256-Lc2hbmZnnXQa0vzlJCizNBQ5WCOI5sJglTTe5gWVYUA=",
-            "rev": "f02bffad0fd57f3acfa835c3f2899c5b71ff8be0",
-            "url": "https://chromium.googlesource.com/chromium/src/third_party/freetype2.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/fuzztest/src": {
-        "args": {
-            "hash": "sha256-UYmzjOX8k+CWL+xOIF3NiEL3TRUjS8JflortB2RUT4o=",
-            "rev": "0021f30508bc7f73fa5270962d022acb480d242f",
-            "url": "https://chromium.googlesource.com/external/github.com/google/fuzztest.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/google_benchmark/src": {
-        "args": {
-            "hash": "sha256-gztnxui9Fe/FTieMjdvfJjWHjkImtlsHn6fM1FruyME=",
-            "rev": "344117638c8ff7e239044fd0fa7085839fc03021",
-            "url": "https://chromium.googlesource.com/external/github.com/google/benchmark.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/googletest/src": {
-        "args": {
-            "hash": "sha256-Iv/7r79cKC1pFkxPPHK/IHv/HFx18XZ4YVr+C2CX8+M=",
-            "rev": "62df7bdbc10887e094661e07ec2595b7920376fd",
-            "url": "https://chromium.googlesource.com/external/github.com/google/googletest.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/grpc/src": {
-        "args": {
-            "hash": "sha256-64JEVCx/PCM0dvv7kAQvSjLc0QbRAZVBDzwD/FAV6T8=",
-            "rev": "822dab21d9995c5cf942476b35ca12a1aa9d2737",
-            "url": "https://chromium.googlesource.com/external/github.com/grpc/grpc.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/gtest-parallel": {
-        "args": {
-            "hash": "sha256-VUuk5tBTh+aU2dxVWUF1FePWlKUJaWSiGSXk/J5zgHw=",
-            "rev": "96f4f904922f9bf66689e749c40f314845baaac8",
-            "url": "https://chromium.googlesource.com/external/github.com/google/gtest-parallel"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/harfbuzz-ng/src": {
-        "args": {
-            "hash": "sha256-iR49rfGDKxPObCff1/30hYHpP5FpZ28ROgMZhNk9eFY=",
-            "rev": "1da053e87f0487382404656edca98b85fe51f2fd",
-            "url": "https://chromium.googlesource.com/external/github.com/harfbuzz/harfbuzz.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/icu": {
-        "args": {
-            "hash": "sha256-7568UHNDOzyTCLy3TAwxZLUrKfB6A1yKA0wVZQJjKoI=",
-            "rev": "4239b1559d11d4fa66c100543eda4161e060311e",
-            "url": "https://chromium.googlesource.com/chromium/deps/icu.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/instrumented_libs": {
-        "args": {
-            "hash": "sha256-kHKGADAgzlaeckXFbpU1GhJK+zkiRd9XvdtPF6qrQFY=",
-            "rev": "bb6dbcf2df7a9beb34c3773ef4df161800e3aed9",
-            "url": "https://chromium.googlesource.com/chromium/third_party/instrumented_libraries.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/jsoncpp/source": {
-        "args": {
-            "hash": "sha256-bSLNcoYBz3QCt5VuTR056V9mU2PmBuYBa0W6hFg2m8Q=",
-            "rev": "42e892d96e47b1f6e29844cc705e148ec4856448",
-            "url": "https://chromium.googlesource.com/external/github.com/open-source-parsers/jsoncpp.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/libaom/source/libaom": {
-        "args": {
-            "hash": "sha256-2XHqNAmv2L3TEFXu4Q6rnASLmuE93QplSVKNqyhlKUk=",
-            "rev": "840f8797871cc587f7113ea9d2483a1156d57c0e",
-            "url": "https://aomedia.googlesource.com/aom.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/libc++/src": {
-        "args": {
-            "hash": "sha256-7skqaen0XqbRvAGXQ0/3kea3vRInktdP3DOBeIBiGlQ=",
-            "rev": "6a68fd412b9aecd515a20a7cf84d11b598bfaf96",
-            "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxx.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/libc++abi/src": {
-        "args": {
-            "hash": "sha256-zPm+Rif9fITazDvvm6SvLq8gwcPzPbuaXlRbyYqv7JA=",
-            "rev": "9a1d90c3b412d5ebeb97a6e33d98e1d0dd923221",
-            "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxxabi.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/libjpeg_turbo": {
-        "args": {
-            "hash": "sha256-qgHXAjCDFxQ+QqJ8pSmI1NUvHvKKTi4MkIe1I/+hUAI=",
-            "rev": "927aabfcd26897abb9776ecf2a6c38ea5bb52ab6",
-            "url": "https://chromium.googlesource.com/chromium/deps/libjpeg_turbo.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/libsrtp": {
-        "args": {
-            "hash": "sha256-4qEZ9MD97MoqCUlZtbEhIKy+fDO1iIWqyrBsKwkjXTg=",
-            "rev": "000edd791434c8738455f10e0dd6b268a4852c0b",
-            "url": "https://chromium.googlesource.com/chromium/deps/libsrtp.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/libunwind/src": {
-        "args": {
-            "hash": "sha256-0OBelaxkKdajYXrGgz08nyPZhxqpsnFXiF3m8DGQkDo=",
-            "rev": "efc3baa2d1ece3630fcfa72bef93ed831bcaec4c",
-            "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libunwind.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/libvpx/source/libvpx": {
-        "args": {
-            "hash": "sha256-7GInV/uHuK6bUa1dSBuxJn6adyjfoOqSqfmfTvQbAoc=",
-            "rev": "906334ac1de2b0afa666472dce5545b82c1251fb",
-            "url": "https://chromium.googlesource.com/webm/libvpx.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/libyuv": {
-        "args": {
-            "hash": "sha256-gTNmhYuYmt/JmWSAVbcE4PqG3kW/JaL7XEWXbiNVfMM=",
-            "rev": "a8e59d207483f75b87dd5fc670e937672cdf5776",
-            "url": "https://chromium.googlesource.com/libyuv/libyuv.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/llvm-libc/src": {
-        "args": {
-            "hash": "sha256-Q0Y/jvAOovOGYTgdDivVQD0CJciuEAt91DCBNNQHwnE=",
-            "rev": "98ed09318387deb45282ca1c92a384499860b76a",
-            "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libc.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/lss": {
-        "args": {
-            "hash": "sha256-hE8uZf9Fst66qJkoVYChiB8G41ie+k9M4X0W+5JUSdw=",
-            "rev": "ce877209e11aa69dcfffbd53ef90ea1d07136521",
-            "url": "https://chromium.googlesource.com/linux-syscall-support.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/nasm": {
-        "args": {
-            "hash": "sha256-SiRXHsUlWXtH6dbDjDjqNAm105ibEB3jOfNtQAM4CaY=",
-            "rev": "f477acb1049f5e043904b87b825c5915084a9a29",
-            "url": "https://chromium.googlesource.com/chromium/deps/nasm.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/openh264/src": {
-        "args": {
-            "hash": "sha256-S7dS2IZwt4p4ZrF6K7E5HnwKuI3owU2I7vwtu95uTkE=",
-            "rev": "478e5ab3eca30e600006d5a0a08b176fd34d3bd1",
-            "url": "https://chromium.googlesource.com/external/github.com/cisco/openh264"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/perfetto": {
-        "args": {
-            "hash": "sha256-WXBjGcWZQWrfSQRVv7NfxVv483cf04rNfmXzqyuy9bk=",
-            "rev": "e57316a6ae4e85e9bc8ba82a6c6a93eb5d9a72aa",
-            "url": "https://android.googlesource.com/platform/external/perfetto.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/protobuf-javascript/src": {
-        "args": {
-            "hash": "sha256-TmP6xftUVTD7yML7UEM/DB8bcsL5RFlKPyCpcboD86U=",
-            "rev": "e34549db516f8712f678fcd4bc411613b5cc5295",
-            "url": "https://chromium.googlesource.com/external/github.com/protocolbuffers/protobuf-javascript"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/third_party/re2/src": {
-        "args": {
-            "hash": "sha256-IeANwJlJl45yf8iu/AZNDoiyIvTCZIeK1b74sdCfAIc=",
-            "rev": "6dcd83d60f7944926bfd308cc13979fc53dd69ca",
-            "url": "https://chromium.googlesource.com/external/github.com/google/re2.git"
-        },
-        "fetcher": "fetchFromGitiles"
-    },
-    "src/tools": {
-        "args": {
-            "hash": "sha256-o4Q+uDF+TUDlu/bcjBEn3o3UuF5q9h1Vf/gx16bnlYs=",
-            "rev": "c809c4133185094fbd75508202221ff14fc92f7c",
-            "url": "https://chromium.googlesource.com/chromium/src/tools"
-        },
-        "fetcher": "fetchFromGitiles"
-    }
-}
diff --git a/pkgs/by-name/si/signal-desktop-source/webrtc.nix b/pkgs/by-name/si/signal-desktop-source/webrtc.nix
deleted file mode 100644
index 4b36523276b4..000000000000
--- a/pkgs/by-name/si/signal-desktop-source/webrtc.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  stdenv,
-  lib,
-  ninja,
-  gn,
-  python3,
-  pkg-config,
-  glib,
-  alsa-lib,
-  pulseaudio,
-  writeShellScriptBin,
-  gclient2nix,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "signal-webrtc";
-  version = finalAttrs.gclientDeps."src".path.rev;
-
-  gclientDeps = gclient2nix.importGclientDeps ./webrtc-sources.json;
-  sourceRoot = "src";
-
-  preConfigure = ''
-    echo "$SOURCE_DATE_EPOCH" > build/util/LASTCHANGE.committime
-    echo "generate_location_tags = true" >> build/config/gclient_args.gni
-    substituteInPlace build/toolchain/linux/BUILD.gn \
-      --replace-fail 'toolprefix = "aarch64-linux-gnu-"' 'toolprefix = ""'
-    patchShebangs build/mac/should_use_hermetic_xcode.py
-  '';
-
-  nativeBuildInputs = [
-    gn
-    ninja
-    (writeShellScriptBin "vpython3" ''
-      exec python3 "$@"
-    '')
-    python3
-    pkg-config
-    gclient2nix.gclientUnpackHook
-  ];
-
-  buildInputs = [
-    glib
-    alsa-lib
-    pulseaudio
-  ];
-
-  gnFlags = [
-    ''target_os="linux"''
-    "use_sysroot=false"
-    "is_clang=false"
-    "treat_warnings_as_errors=false"
-
-    # https://github.com/signalapp/ringrtc/blob/main/bin/build-electron
-    "rtc_build_examples=false"
-    "rtc_build_tools=false"
-    "rtc_use_x11=false"
-    "rtc_enable_sctp=false"
-    "rtc_libvpx_build_vp9=true"
-    "rtc_disable_metrics=true"
-    "rtc_disable_trace_events=true"
-    "is_debug=false"
-    "symbol_level=1"
-    "rtc_include_tests=false"
-    "rtc_enable_protobuf=false"
-  ];
-  ninjaFlags = [ "webrtc" ];
-
-  installPhase = ''
-    install -D obj/libwebrtc${stdenv.hostPlatform.extensions.staticLibrary} $out/lib/libwebrtc${stdenv.hostPlatform.extensions.staticLibrary}
-  '';
-
-  meta = {
-    description = "WebRTC library used by Signal";
-    homepage = "https://github.com/SignalApp/webrtc";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/si/signal-desktop/libsignal-node.nix b/pkgs/by-name/si/signal-desktop/libsignal-node.nix
new file mode 100644
index 000000000000..a1d45fe6a3d0
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop/libsignal-node.nix
@@ -0,0 +1,86 @@
+{
+  stdenv,
+  rustPlatform,
+  fetchNpmDeps,
+  npmHooks,
+  protobuf,
+  clang,
+  gitMinimal,
+  cmake,
+  boringssl,
+  runCommand,
+  fetchFromGitHub,
+  python3,
+  nodejs,
+}:
+let
+  # boring-sys expects the static libraries in build/ instead of lib/
+  boringssl-wrapper = runCommand "boringssl-wrapper" { } ''
+    mkdir $out
+    cd $out
+    ln -s ${boringssl.out}/lib build
+    ln -s ${boringssl.dev}/include include
+  '';
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "libsignal-node";
+  version = "0.67.4";
+
+  src = fetchFromGitHub {
+    owner = "signalapp";
+    repo = "libsignal";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-s7vTzAOWKvGCkrWcxDcKptsmxvW5VxrF5X9Vfkjj1jA=";
+  };
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-wxBbq4WtqzHbdro+tm2hU6JVwTgC2X/Cx9po+ndgECg=";
+
+  npmRoot = "node";
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-npm-deps";
+    inherit (finalAttrs) version src;
+    sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
+    hash = "sha256-GJTNuVK1YGDpx89fF6hXXd+/fEqnFMG5FgJUJhp6344=";
+  };
+
+  nativeBuildInputs = [
+    python3
+    protobuf
+    nodejs
+    clang
+    gitMinimal
+    cmake
+    npmHooks.npmConfigHook
+    rustPlatform.bindgenHook
+  ];
+  env.BORING_BSSL_PATH = "${boringssl-wrapper}";
+  env.NIX_LDFLAGS = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
+
+  patchPhase = ''
+    runHook prePatch
+
+    substituteInPlace node/binding.gyp \
+      --replace-fail "'--out-dir', '<(PRODUCT_DIR)/'," \
+                     "'--out-dir', '$out/lib/<(NODE_OS_NAME)-<(target_arch)/'," \
+      --replace-fail "'target_name': 'libsignal_client_<(NODE_OS_NAME)_<(target_arch).node'," \
+                     "'target_name': '@signalapp+libsignal-client',"
+
+    substituteInPlace node/build_node_bridge.py \
+      --replace-fail "dst_base = 'libsignal_client_%s_%s' % (node_os_name, node_arch)" \
+                     "dst_base = '@signalapp+libsignal-client'"
+
+    runHook postPatch
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pushd node
+    npx node-gyp rebuild
+    popd
+
+    runHook postBuild
+  '';
+
+  dontCargoInstall = true;
+})
diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
new file mode 100644
index 000000000000..2c32b9d68415
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -0,0 +1,279 @@
+{
+  stdenv,
+  lib,
+  nodejs_22,
+  pnpm_10,
+  electron_35,
+  python3,
+  makeWrapper,
+  callPackage,
+  fetchFromGitHub,
+  jq,
+  makeDesktopItem,
+  copyDesktopItems,
+  replaceVars,
+  noto-fonts-color-emoji,
+  nixosTests,
+  withAppleEmojis ? false,
+}:
+let
+  nodejs = nodejs_22;
+  pnpm = pnpm_10.override { inherit nodejs; };
+  electron = electron_35;
+
+  nodeOS =
+    {
+      "linux" = "linux";
+      "darwin" = "darwin";
+    }
+    .${stdenv.hostPlatform.parsed.kernel.name}
+      or (throw "unsupported platform ${stdenv.hostPlatform.parsed.kernel.name}");
+
+  nodeArch =
+    {
+      # https://nodejs.org/api/os.html#osarch
+      "x86_64" = "x64";
+      "aarch64" = "arm64";
+    }
+    .${stdenv.hostPlatform.parsed.cpu.name}
+      or (throw "unsupported platform ${stdenv.hostPlatform.parsed.cpu.name}");
+
+  libsignal-node = callPackage ./libsignal-node.nix { inherit nodejs; };
+  signal-sqlcipher = callPackage ./signal-sqlcipher.nix { inherit pnpm nodejs; };
+
+  webrtc = callPackage ./webrtc.nix { };
+  ringrtc = callPackage ./ringrtc.nix { inherit webrtc; };
+
+  # Noto Color Emoji PNG files for emoji replacement; see below.
+  noto-fonts-color-emoji-png = noto-fonts-color-emoji.overrideAttrs (prevAttrs: {
+    pname = "noto-fonts-color-emoji-png";
+
+    # The build produces 136×128 PNGs by default for arcane font
+    # reasons, but we want square PNGs.
+    buildFlags = prevAttrs.buildFlags or [ ] ++ [ "BODY_DIMENSIONS=128x128" ];
+
+    makeTargets = [ "compressed" ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/share
+      mv build/compressed_pngs $out/share/noto-fonts-color-emoji-png
+      python3 add_aliases.py --srcdir=$out/share/noto-fonts-color-emoji-png
+
+      runHook postInstall
+    '';
+  });
+
+  version = "7.50.0";
+
+  src = fetchFromGitHub {
+    owner = "signalapp";
+    repo = "Signal-Desktop";
+    tag = "v${version}";
+    hash = "sha256-APdwETadRIQRJ/Wdxqnr2R5H/7Qqbacpp+SV16jesDw=";
+  };
+
+  sticker-creator = stdenv.mkDerivation (finalAttrs: {
+    pname = "signal-desktop-sticker-creator";
+    inherit version;
+    src = src + "/sticker-creator";
+
+    pnpmDeps = pnpm.fetchDeps {
+      inherit (finalAttrs) pname src version;
+      hash = "sha256-TuPyRVNFIlR0A4YHMpQsQ6m+lm2fsp79FzQ1P5qqjIc=";
+    };
+
+    nativeBuildInputs = [
+      nodejs
+      pnpm.configHook
+    ];
+
+    buildPhase = ''
+      runHook preBuild
+      pnpm run build
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      cp -r dist $out
+      runHook postInstall
+    '';
+  });
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "signal-desktop";
+  inherit src version;
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm.configHook
+    makeWrapper
+    copyDesktopItems
+    python3
+    jq
+  ];
+  buildInputs = (lib.optional (!withAppleEmojis) noto-fonts-color-emoji-png);
+
+  patches = lib.optional (!withAppleEmojis) (
+    replaceVars ./replace-apple-emoji-with-noto-emoji.patch {
+      noto-emoji-pngs = "${noto-fonts-color-emoji-png}/share/noto-fonts-color-emoji-png";
+    }
+  );
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      patches
+      ;
+    hash =
+      if withAppleEmojis then
+        "sha256-BcKHVMrD8b9u/5hNtAY5V2vjTVHItob0EG89soFSwa4="
+      else
+        "sha256-GdeCIUV0aTwnEV55/RnpESDBrkpcVVa+1XhUmUIgBPU=";
+  };
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+    SIGNAL_ENV = "production";
+    SOURCE_DATE_EPOCH = 1744232207;
+  };
+
+  preBuild = ''
+    if [ "`jq -r '.engines.node' < package.json | head -c 2`" != `head -c 2 <<< "${nodejs.version}"` ]
+    then
+      die "nodejs version mismatch"
+    fi
+
+    if [ "`jq -r '.devDependencies.electron' < package.json | head -c 2`" != `head -c 2 <<< "${electron.version}"` ]
+    then
+      die "electron version mismatch"
+    fi
+
+    if [ "`jq -r '.dependencies."@signalapp/libsignal-client"' < package.json`" != "${libsignal-node.version}" ]
+    then
+      die "libsignal-client version mismatch"
+    fi
+
+    if [ "`jq -r '.dependencies."@signalapp/sqlcipher"' < package.json`" != "${signal-sqlcipher.version}" ]
+    then
+      die "signal-sqlcipher version mismatch"
+    fi
+
+    if [ "`jq -r '.dependencies."@signalapp/ringrtc"' < package.json`" != "${ringrtc.version}" ]
+    then
+      die "ringrtc version mismatch"
+    fi
+
+    mkdir -p node_modules/@signalapp/ringrtc/build
+    install -D ${ringrtc}/lib/libringrtc${stdenv.hostPlatform.extensions.library} \
+      node_modules/@signalapp/ringrtc/build/${nodeOS}/libringrtc-${nodeArch}.node
+
+    rm -fr node_modules/@signalapp/libsignal-client/prebuilds
+    cp -r ${libsignal-node}/lib node_modules/@signalapp/libsignal-client/prebuilds
+
+    rm -fr node_modules/@signalapp/sqlcipher
+    cp -r ${signal-sqlcipher} node_modules/@signalapp/sqlcipher
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    export npm_config_nodedir=${electron.headers}
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+    cp -r ${sticker-creator} sticker-creator/dist
+
+    pnpm run generate
+    pnpm exec electron-builder \
+      --dir \
+      --config.extraMetadata.environment=$SIGNAL_ENV \
+      -c.electronDist=electron-dist \
+      -c.electronVersion=${electron.version}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/
+    cp -r dist/*-unpacked/resources $out/share/signal-desktop
+
+    for icon in build/icons/png/*
+    do
+      install -Dm644 $icon $out/share/icons/hicolor/`basename ''${icon%.png}`/apps/signal-desktop.png
+    done
+
+    makeWrapper '${lib.getExe electron}' "$out/bin/signal-desktop" \
+      --add-flags "$out/share/signal-desktop/app.asar" \
+      --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = finalAttrs.pname;
+      desktopName = "Signal";
+      exec = "${finalAttrs.meta.mainProgram} %U";
+      type = "Application";
+      terminal = false;
+      icon = "signal-desktop";
+      comment = "Private messaging from your desktop";
+      startupWMClass = "signal";
+      mimeTypes = [
+        "x-scheme-handler/sgnl"
+        "x-scheme-handler/signalcaptcha"
+      ];
+      categories = [
+        "Network"
+        "InstantMessaging"
+        "Chat"
+      ];
+    })
+  ];
+
+  passthru = {
+    inherit
+      libsignal-node
+      ringrtc
+      webrtc
+      sticker-creator
+      signal-sqlcipher
+      ;
+    tests.application-launch = nixosTests.signal-desktop;
+    updateScript.command = [ ./update.sh ];
+  };
+
+  meta = {
+    description = "Private, simple, and secure messenger (nixpkgs build)";
+    longDescription = ''
+      Signal Desktop is an Electron application that links with your
+      "Signal Android" or "Signal iOS" app.
+    '';
+    homepage = "https://signal.org/";
+    changelog = "https://github.com/signalapp/Signal-Desktop/releases/tag/v${finalAttrs.version}";
+    license =
+      with lib.licenses;
+      [
+        agpl3Only
+
+        # Various npm packages
+        free
+      ]
+      ++ lib.optional withAppleEmojis unfree;
+    maintainers = with lib.maintainers; [
+      marcin-serwin
+    ];
+    mainProgram = "signal-desktop";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
diff --git a/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch b/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
new file mode 100644
index 000000000000..5d235dc80041
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop/replace-apple-emoji-with-noto-emoji.patch
@@ -0,0 +1,146 @@
+diff --git a/ACKNOWLEDGMENTS.md b/ACKNOWLEDGMENTS.md
+index 2c963f1..96edd02 100644
+--- a/ACKNOWLEDGMENTS.md
++++ b/ACKNOWLEDGMENTS.md
+@@ -1636,30 +1636,6 @@ Signal Desktop makes use of the following open source projects.
+     OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
+     SOFTWARE.
+ 
+-## emoji-datasource-apple
+-
+-    The MIT License (MIT)
+-
+-    Copyright (c) 2013 Cal Henderson
+-
+-    Permission is hereby granted, free of charge, to any person obtaining a copy
+-    of this software and associated documentation files (the "Software"), to deal
+-    in the Software without restriction, including without limitation the rights
+-    to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
+-    copies of the Software, and to permit persons to whom the Software is
+-    furnished to do so, subject to the following conditions:
+-
+-    The above copyright notice and this permission notice shall be included in all
+-    copies or substantial portions of the Software.
+-
+-    THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
+-    IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
+-    FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
+-    AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
+-    LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
+-    OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
+-    SOFTWARE.
+-
+ ## emoji-regex
+ 
+     Copyright Mathias Bynens <https://mathiasbynens.be/>
+diff --git a/app/protocol_filter.ts b/app/protocol_filter.ts
+index 68dceea..4b35bb1 100644
+--- a/app/protocol_filter.ts
++++ b/app/protocol_filter.ts
+@@ -59,6 +59,7 @@ function _createFileHandler({
+   const allowedRoots = [
+     userDataPath,
+     installPath,
++    "@noto-emoji-pngs@",
+     getAvatarsPath(userDataPath),
+     getBadgesPath(userDataPath),
+     getDraftPath(userDataPath),
+diff --git a/package.json b/package.json
+index 5755fec..86125ba 100644
+--- a/package.json
++++ b/package.json
+@@ -137,7 +137,6 @@
+     "dashdash": "2.0.0",
+     "direction": "1.0.4",
+     "emoji-datasource": "15.1.2",
+-    "emoji-datasource-apple": "15.1.2",
+     "emoji-regex": "10.4.0",
+     "encoding": "0.1.13",
+     "fabric": "4.6.0",
+@@ -649,4 +648,4 @@
+       "sticker-creator/dist/**"
+     ]
+   }
+-}
++}
+\ No newline at end of file
+diff --git a/pnpm-lock.yaml b/pnpm-lock.yaml
+index f04b2b1..070fa0f 100644
+--- a/pnpm-lock.yaml
++++ b/pnpm-lock.yaml
+@@ -184,9 +184,6 @@ importers:
+       emoji-datasource:
+         specifier: 15.1.2
+         version: 15.1.2
+-      emoji-datasource-apple:
+-        specifier: 15.1.2
+-        version: 15.1.2
+       emoji-regex:
+         specifier: 10.4.0
+         version: 10.4.0
+@@ -4817,9 +4814,6 @@ packages:
+     resolution: {integrity: sha512-DeWwawk6r5yR9jFgnDKYt4sLS0LmHJJi3ZOnb5/JdbYwj3nW+FxQnHIjhBKz8YLC7oRNPVM9NQ47I3CVx34eqQ==}
+     engines: {node: '>=12'}
+ 
+-  emoji-datasource-apple@15.1.2:
+-    resolution: {integrity: sha512-32UZTK36x4DlvgD1smkmBlKmmJH7qUr5Qut4U/on2uQLGqNXGbZiheq6/LEA8xRQEUrmNrGEy25wpEI6wvYmTg==}
+-
+   emoji-datasource@15.1.2:
+     resolution: {integrity: sha512-tXAqGsrDVhgCRpFePtaD9P4Z8Ro2SUQSL/4MIJBG0SxqQJaMslEbin8J53OaFwEBu6e7JxFaIF6s4mw9+8acAQ==}
+ 
+@@ -14990,8 +14984,6 @@ snapshots:
+ 
+   emittery@0.13.1: {}
+ 
+-  emoji-datasource-apple@15.1.2: {}
+-
+   emoji-datasource@15.1.2: {}
+ 
+   emoji-regex@10.4.0: {}
+diff --git a/stylesheets/components/fun/FunEmoji.scss b/stylesheets/components/fun/FunEmoji.scss
+index 78c7563..83d196c 100644
+--- a/stylesheets/components/fun/FunEmoji.scss
++++ b/stylesheets/components/fun/FunEmoji.scss
+@@ -5,19 +5,9 @@
+ $emoji-sprite-sheet-grid-item-count: 62;
+ 
+ @mixin emoji-sprite($sheet, $margin, $scale) {
+-  $size: calc($sheet * 1px * $scale);
+-  $margin-start: calc($margin * $scale);
+-  $margin-end: calc($margin * $scale);
+-  $size-outer: calc($size + $margin-start + $margin-end);
+-  $image: url('../images/emoji-sheet-#{$sheet}.webp');
+-  background-image: $image;
+-  background-size: calc($size-outer * $emoji-sprite-sheet-grid-item-count);
+-  background-position-x: calc(
+-    var(--fun-emoji-sheet-x) * ($size-outer * -1) + ($margin-start * -1)
+-  );
+-  background-position-y: calc(
+-    var(--fun-emoji-sheet-y) * ($size-outer * -1) + ($margin-start * -1)
+-  );
++  background-image: var(--fun-emoji-jumbo-image);
++  background-size: contain;
++  background-position: center;
+   background-repeat: no-repeat;
+ }
+ 
+diff --git a/ts/components/fun/FunEmoji.tsx b/ts/components/fun/FunEmoji.tsx
+index 08785e8..d25b868 100644
+--- a/ts/components/fun/FunEmoji.tsx
++++ b/ts/components/fun/FunEmoji.tsx
+@@ -10,7 +10,14 @@ export const FUN_STATIC_EMOJI_CLASS = 'FunStaticEmoji';
+ export const FUN_INLINE_EMOJI_CLASS = 'FunInlineEmoji';
+ 
+ function getEmojiJumboUrl(emoji: EmojiVariantData): string {
+-  return `emoji://jumbo?emoji=${encodeURIComponent(emoji.value)}`;
++  const emojiToNotoName = (emoji: string): string =>
++    `emoji_u${
++      [...emoji]
++        .filter(c => c != "\ufe0f")
++        .map(c => c.codePointAt(0)?.toString(16).padStart(4, "0"))
++        .join("_")
++    }.png`;
++  return `file://@noto-emoji-pngs@/${emojiToNotoName(emoji.value)}`;
+ }
+ 
+ export type FunStaticEmojiSize =
diff --git a/pkgs/by-name/si/signal-desktop/ringrtc.nix b/pkgs/by-name/si/signal-desktop/ringrtc.nix
new file mode 100644
index 000000000000..399ef7f00e75
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop/ringrtc.nix
@@ -0,0 +1,45 @@
+{
+  rustPlatform,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  protobuf,
+  webrtc,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ringrtc";
+  version = "2.50.3";
+
+  src = fetchFromGitHub {
+    owner = "signalapp";
+    repo = "ringrtc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EuryWZMMTkrDPheVv0wBsH+zL3LylxSSPS+nNnn3cmM=";
+  };
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-/c+tpTh5X05HLqAHsA/YvWxqy7TSUy49g6OtIQg+rMs=";
+
+  cargoBuildFlags = [
+    "-p"
+    "ringrtc"
+    "--features"
+    "electron"
+  ];
+  doCheck = false;
+
+  nativeBuildInputs = [
+    protobuf
+    cmake
+  ];
+  buildInputs = [
+    webrtc
+  ];
+
+  meta = {
+    homepage = "https://github.com/signalapp/ringrtc";
+    description = "RingRTC library used by Signal";
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
new file mode 100644
index 000000000000..37ebead94a60
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop/signal-sqlcipher.nix
@@ -0,0 +1,74 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  pnpm,
+  nodejs,
+  rustPlatform,
+  cargo,
+  dump_syms,
+  python3,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "node-sqlcipher";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "signalapp";
+    repo = "node-sqlcipher";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fuChNio2iWYuxIj40jW1lJCZItnQKrzX7m1gJeeajvs=";
+  };
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-regaYG+SDvIgdnHQVR1GG1A1FSBXpzFfLuyTEdMt1kQ=";
+  };
+
+  cargoRoot = "deps/extension";
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    name = "sqlcipher-signal-exentsion";
+    inherit (finalAttrs) src cargoRoot;
+    hash = "sha256-qT4HM/FRL8qugKKNlMYM/0zgUsC6cDOa9fgd1d4VIrc=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm.configHook
+    rustPlatform.cargoSetupHook
+    cargo
+    dump_syms
+    python3
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    export npm_config_nodedir=${nodejs}
+    pnpm run prebuildify
+    pnpm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist $out
+    cp -r prebuilds $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Fast N-API-based Node.js addon wrapping sqlcipher and FTS5 segmenting APIs";
+    homepage = "https://github.com/signalapp/node-sqlcipher/tree/main";
+    license = with lib.licenses; [
+      agpl3Only
+
+      # deps/sqlcipher
+      bsd3
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/si/signal-desktop/update.sh b/pkgs/by-name/si/signal-desktop/update.sh
new file mode 100755
index 000000000000..d4dca6e74ef8
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop/update.sh
@@ -0,0 +1,64 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p bash nix-update common-updater-scripts curl coreutils jq gclient2nix
+
+set -ex
+
+SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
+
+curl_github() {
+  curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} "$@"
+}
+
+releaseInfo="`curl_github \
+  "https://api.github.com/repos/signalapp/Signal-Desktop/releases/latest"`"
+
+releaseTag="`jq -r ".tag_name" <<< $releaseInfo`"
+releaseDate="`jq -r ".created_at" <<< $releaseInfo`"
+releaseEpoch=`date -d $releaseDate +%s`
+
+packageJson="`curl_github "https://raw.githubusercontent.com/signalapp/Signal-Desktop/refs/tags/$releaseTag/package.json"`"
+
+latestVersion="`jq -r '.version' <<< $packageJson`"
+nodeVersion="`jq -r '.engines.node' <<< $packageJson | cut -d. -f1`"
+electronVersion="`jq -r '.devDependencies.electron' <<< $packageJson | cut -d. -f1`"
+libsignalClientVersion=`jq -r '.dependencies."@signalapp/libsignal-client"' <<< $packageJson`
+signalSqlcipherVersion=`jq -r '.dependencies."@signalapp/sqlcipher"' <<< $packageJson`
+ringrtcVersion=`jq -r '.dependencies."@signalapp/ringrtc"' <<< $packageJson`
+ringrtcVersionProperties="`curl_github "https://raw.githubusercontent.com/signalapp/ringrtc/refs/tags/v$ringrtcVersion/config/version.properties"`"
+webrtcVersion="`grep --only-matching "^webrtc.version=.*$" <<< $ringrtcVersionProperties | sed "s/webrtc.version=//g"`"
+
+sed -E -i "s/(nodejs_)../\1$nodeVersion/" $SCRIPT_DIR/package.nix
+sed -E -i "s/(electron_)../\1$electronVersion/" $SCRIPT_DIR/package.nix
+sed -E -i "s/(SOURCE_DATE_EPOCH = )[0-9]+/\1$releaseEpoch/" $SCRIPT_DIR/package.nix
+
+sed -E -i "s/(withAppleEmojis \? )false/\1true/" $SCRIPT_DIR/package.nix
+nix-update signal-desktop --subpackage sticker-creator --version="$latestVersion"
+sed -E -i "s/(withAppleEmojis \? )true/\1false/" $SCRIPT_DIR/package.nix
+update-source-version signal-desktop \
+  --ignore-same-version \
+  --source-key=pnpmDeps
+
+update-source-version signal-desktop.libsignal-node \
+  "$libsignalClientVersion"
+update-source-version signal-desktop.libsignal-node \
+  --ignore-same-version \
+  --source-key=cargoDeps.vendorStaging
+update-source-version signal-desktop.libsignal-node \
+  --ignore-same-version \
+  --source-key=npmDeps
+
+update-source-version signal-desktop.signal-sqlcipher \
+  "$signalSqlcipherVersion"
+update-source-version signal-desktop.signal-sqlcipher \
+  --ignore-same-version \
+  --source-key=cargoDeps.vendorStaging
+update-source-version signal-desktop.signal-sqlcipher \
+  --ignore-same-version \
+  --source-key=pnpmDeps
+
+update-source-version signal-desktop.ringrtc "$ringrtcVersion"
+update-source-version signal-desktop.ringrtc \
+  --ignore-same-version \
+  --source-key=cargoDeps.vendorStaging
+
+gclient2nix generate "https://github.com/signalapp/webrtc@$webrtcVersion" > $SCRIPT_DIR/webrtc-sources.json
diff --git a/pkgs/by-name/si/signal-desktop/webrtc-sources.json b/pkgs/by-name/si/signal-desktop/webrtc-sources.json
new file mode 100644
index 000000000000..f72ef145f67c
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop/webrtc-sources.json
@@ -0,0 +1,364 @@
+{
+    "src": {
+        "args": {
+            "hash": "sha256-xKv606lqGgC27sf5WVPxkVRI5wixmRxQvOs1+pgORxc=",
+            "owner": "signalapp",
+            "repo": "webrtc",
+            "rev": "6834g"
+        },
+        "fetcher": "fetchFromGitHub"
+    },
+    "src/base": {
+        "args": {
+            "hash": "sha256-1e9jieGg8q0jrVkxN5chnslHTVkuul6ZAkaNrphF75s=",
+            "rev": "69f3676cdbd05660c136a6cc3b23383cbabe53d8",
+            "url": "https://chromium.googlesource.com/chromium/src/base"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/build": {
+        "args": {
+            "hash": "sha256-Si7wgZ895XWALVdMLiKoACB8w6H5IUvpKIOdtasfbCs=",
+            "rev": "05874e6c9429039f1747034af61de1fe2ea1ed06",
+            "url": "https://chromium.googlesource.com/chromium/src/build"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/buildtools": {
+        "args": {
+            "hash": "sha256-XbY2NHW5twzMpACa689F0n3Pie2RJOFeu2JNOM1yERM=",
+            "rev": "db0eae9640184fb132061f248f6108771a6ea2d4",
+            "url": "https://chromium.googlesource.com/chromium/src/buildtools"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/ringrtc/opus/src": {
+        "args": {
+            "hash": "sha256-Vztq+Z388Welj2cfChumimfEXtVn4zCcrGBedZFoTmM=",
+            "owner": "xiph",
+            "repo": "opus",
+            "rev": "0e30966b198ad28943799eaf5b3b08100b6f70c3"
+        },
+        "fetcher": "fetchFromGitHub"
+    },
+    "src/testing": {
+        "args": {
+            "hash": "sha256-P8zXemUOv6dpElAW7zmiy6L26nPeQk7R08zqz3Iatls=",
+            "rev": "eac4c18f749488d7232af275405e0e1b67d84cb3",
+            "url": "https://chromium.googlesource.com/chromium/src/testing"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party": {
+        "args": {
+            "hash": "sha256-6Hhx+aLqZgs8/Ykn5YilzsRlqbh48Uj5W5rY5CBMwf8=",
+            "rev": "9d80a193fbfe8e2f2a29be2efeee93de9a826dcb",
+            "url": "https://chromium.googlesource.com/chromium/src/third_party"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/boringssl/src": {
+        "args": {
+            "hash": "sha256-glHy/C18/oHy77IUC9uHaMA9IhbcaO0X/Ek+RoFwZFg=",
+            "rev": "0fa9014d861f024e28fb491ed7b1cfd44103dee7",
+            "url": "https://boringssl.googlesource.com/boringssl.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/breakpad/breakpad": {
+        "args": {
+            "hash": "sha256-kTkwRfaqw5ZCHEvu2YPZ+1vCfekHkY5pY3m9snDN64g=",
+            "rev": "6b0c5b7ee1988a14a4af94564e8ae8bba8a94374",
+            "url": "https://chromium.googlesource.com/breakpad/breakpad.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/catapult": {
+        "args": {
+            "hash": "sha256-SkF+RIIlU8Vl3AmN6kARkLuVz/X5vygNOtGN2K3Sr+M=",
+            "rev": "44791916611acec1cd74c492c7453e46d9b0dbd2",
+            "url": "https://chromium.googlesource.com/catapult.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/ced/src": {
+        "args": {
+            "hash": "sha256-ySG74Rj2i2c/PltEgHVEDq+N8yd9gZmxNktc56zIUiY=",
+            "rev": "ba412eaaacd3186085babcd901679a48863c7dd5",
+            "url": "https://chromium.googlesource.com/external/github.com/google/compact_enc_det.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/clang-format/script": {
+        "args": {
+            "hash": "sha256-whD8isX2ZhLrFzdxHhFP1S/sZDRgyrzLFaVd7OEFqYo=",
+            "rev": "3c0acd2d4e73dd911309d9e970ba09d58bf23a62",
+            "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/clang/tools/clang-format.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/colorama/src": {
+        "args": {
+            "hash": "sha256-6ZTdPYSHdQOLYMSnE+Tp7PgsVTs3U2awGu9Qb4Rg/tk=",
+            "rev": "3de9f013df4b470069d03d250224062e8cf15c49",
+            "url": "https://chromium.googlesource.com/external/colorama.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/crc32c/src": {
+        "args": {
+            "hash": "sha256-KBraGaO5LmmPP+p8RuDogGldbTWdNDK+WzF4Q09keuE=",
+            "rev": "d3d60ac6e0f16780bcfcc825385e1d338801a558",
+            "url": "https://chromium.googlesource.com/external/github.com/google/crc32c.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/dav1d/libdav1d": {
+        "args": {
+            "hash": "sha256-FK3tOLq5NcKQuStY5o8Lv2CXpjYHJm7n+NnyLFMOCxo=",
+            "rev": "389450f61ea0b2057fc9ea393d3065859c4ba7f2",
+            "url": "https://chromium.googlesource.com/external/github.com/videolan/dav1d.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/depot_tools": {
+        "args": {
+            "hash": "sha256-vlBENaVTtbwDJtSswuszcUlx+icZYJeP6ew6MO1cAv0=",
+            "rev": "20b9bdcace7ed561d6a75728c85373503473cb6b",
+            "url": "https://chromium.googlesource.com/chromium/tools/depot_tools.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/ffmpeg": {
+        "args": {
+            "hash": "sha256-j5mpWn4j+U4rRlXbq8okUUXrRKycZkiV+UntiS90ChM=",
+            "rev": "686d6944501a6ee9c849581e3fe343273d4af3f6",
+            "url": "https://chromium.googlesource.com/chromium/third_party/ffmpeg.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/flatbuffers/src": {
+        "args": {
+            "hash": "sha256-tbc45o0MbMvK5XqRUJt5Eg8BU6+TJqlmwFgQhHq6wRM=",
+            "rev": "8db59321d9f02cdffa30126654059c7d02f70c32",
+            "url": "https://chromium.googlesource.com/external/github.com/google/flatbuffers.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/fontconfig/src": {
+        "args": {
+            "hash": "sha256-W5WIgC6A52kY4fNkbsDEa0o+dfd97Rl5NKfgnIRpI00=",
+            "rev": "14d466b30a8ab4a9d789977ed94f2c30e7209267",
+            "url": "https://chromium.googlesource.com/external/fontconfig.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/freetype/src": {
+        "args": {
+            "hash": "sha256-Lc2hbmZnnXQa0vzlJCizNBQ5WCOI5sJglTTe5gWVYUA=",
+            "rev": "f02bffad0fd57f3acfa835c3f2899c5b71ff8be0",
+            "url": "https://chromium.googlesource.com/chromium/src/third_party/freetype2.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/fuzztest/src": {
+        "args": {
+            "hash": "sha256-UYmzjOX8k+CWL+xOIF3NiEL3TRUjS8JflortB2RUT4o=",
+            "rev": "0021f30508bc7f73fa5270962d022acb480d242f",
+            "url": "https://chromium.googlesource.com/external/github.com/google/fuzztest.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/google_benchmark/src": {
+        "args": {
+            "hash": "sha256-gztnxui9Fe/FTieMjdvfJjWHjkImtlsHn6fM1FruyME=",
+            "rev": "344117638c8ff7e239044fd0fa7085839fc03021",
+            "url": "https://chromium.googlesource.com/external/github.com/google/benchmark.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/googletest/src": {
+        "args": {
+            "hash": "sha256-Iv/7r79cKC1pFkxPPHK/IHv/HFx18XZ4YVr+C2CX8+M=",
+            "rev": "62df7bdbc10887e094661e07ec2595b7920376fd",
+            "url": "https://chromium.googlesource.com/external/github.com/google/googletest.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/grpc/src": {
+        "args": {
+            "hash": "sha256-64JEVCx/PCM0dvv7kAQvSjLc0QbRAZVBDzwD/FAV6T8=",
+            "rev": "822dab21d9995c5cf942476b35ca12a1aa9d2737",
+            "url": "https://chromium.googlesource.com/external/github.com/grpc/grpc.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/gtest-parallel": {
+        "args": {
+            "hash": "sha256-VUuk5tBTh+aU2dxVWUF1FePWlKUJaWSiGSXk/J5zgHw=",
+            "rev": "96f4f904922f9bf66689e749c40f314845baaac8",
+            "url": "https://chromium.googlesource.com/external/github.com/google/gtest-parallel"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/harfbuzz-ng/src": {
+        "args": {
+            "hash": "sha256-iR49rfGDKxPObCff1/30hYHpP5FpZ28ROgMZhNk9eFY=",
+            "rev": "1da053e87f0487382404656edca98b85fe51f2fd",
+            "url": "https://chromium.googlesource.com/external/github.com/harfbuzz/harfbuzz.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/icu": {
+        "args": {
+            "hash": "sha256-7568UHNDOzyTCLy3TAwxZLUrKfB6A1yKA0wVZQJjKoI=",
+            "rev": "4239b1559d11d4fa66c100543eda4161e060311e",
+            "url": "https://chromium.googlesource.com/chromium/deps/icu.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/instrumented_libs": {
+        "args": {
+            "hash": "sha256-kHKGADAgzlaeckXFbpU1GhJK+zkiRd9XvdtPF6qrQFY=",
+            "rev": "bb6dbcf2df7a9beb34c3773ef4df161800e3aed9",
+            "url": "https://chromium.googlesource.com/chromium/third_party/instrumented_libraries.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/jsoncpp/source": {
+        "args": {
+            "hash": "sha256-bSLNcoYBz3QCt5VuTR056V9mU2PmBuYBa0W6hFg2m8Q=",
+            "rev": "42e892d96e47b1f6e29844cc705e148ec4856448",
+            "url": "https://chromium.googlesource.com/external/github.com/open-source-parsers/jsoncpp.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/libaom/source/libaom": {
+        "args": {
+            "hash": "sha256-2XHqNAmv2L3TEFXu4Q6rnASLmuE93QplSVKNqyhlKUk=",
+            "rev": "840f8797871cc587f7113ea9d2483a1156d57c0e",
+            "url": "https://aomedia.googlesource.com/aom.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/libc++/src": {
+        "args": {
+            "hash": "sha256-7skqaen0XqbRvAGXQ0/3kea3vRInktdP3DOBeIBiGlQ=",
+            "rev": "6a68fd412b9aecd515a20a7cf84d11b598bfaf96",
+            "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxx.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/libc++abi/src": {
+        "args": {
+            "hash": "sha256-zPm+Rif9fITazDvvm6SvLq8gwcPzPbuaXlRbyYqv7JA=",
+            "rev": "9a1d90c3b412d5ebeb97a6e33d98e1d0dd923221",
+            "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libcxxabi.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/libjpeg_turbo": {
+        "args": {
+            "hash": "sha256-qgHXAjCDFxQ+QqJ8pSmI1NUvHvKKTi4MkIe1I/+hUAI=",
+            "rev": "927aabfcd26897abb9776ecf2a6c38ea5bb52ab6",
+            "url": "https://chromium.googlesource.com/chromium/deps/libjpeg_turbo.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/libsrtp": {
+        "args": {
+            "hash": "sha256-4qEZ9MD97MoqCUlZtbEhIKy+fDO1iIWqyrBsKwkjXTg=",
+            "rev": "000edd791434c8738455f10e0dd6b268a4852c0b",
+            "url": "https://chromium.googlesource.com/chromium/deps/libsrtp.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/libunwind/src": {
+        "args": {
+            "hash": "sha256-0OBelaxkKdajYXrGgz08nyPZhxqpsnFXiF3m8DGQkDo=",
+            "rev": "efc3baa2d1ece3630fcfa72bef93ed831bcaec4c",
+            "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libunwind.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/libvpx/source/libvpx": {
+        "args": {
+            "hash": "sha256-7GInV/uHuK6bUa1dSBuxJn6adyjfoOqSqfmfTvQbAoc=",
+            "rev": "906334ac1de2b0afa666472dce5545b82c1251fb",
+            "url": "https://chromium.googlesource.com/webm/libvpx.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/libyuv": {
+        "args": {
+            "hash": "sha256-gTNmhYuYmt/JmWSAVbcE4PqG3kW/JaL7XEWXbiNVfMM=",
+            "rev": "a8e59d207483f75b87dd5fc670e937672cdf5776",
+            "url": "https://chromium.googlesource.com/libyuv/libyuv.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/llvm-libc/src": {
+        "args": {
+            "hash": "sha256-Q0Y/jvAOovOGYTgdDivVQD0CJciuEAt91DCBNNQHwnE=",
+            "rev": "98ed09318387deb45282ca1c92a384499860b76a",
+            "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/libc.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/lss": {
+        "args": {
+            "hash": "sha256-hE8uZf9Fst66qJkoVYChiB8G41ie+k9M4X0W+5JUSdw=",
+            "rev": "ce877209e11aa69dcfffbd53ef90ea1d07136521",
+            "url": "https://chromium.googlesource.com/linux-syscall-support.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/nasm": {
+        "args": {
+            "hash": "sha256-SiRXHsUlWXtH6dbDjDjqNAm105ibEB3jOfNtQAM4CaY=",
+            "rev": "f477acb1049f5e043904b87b825c5915084a9a29",
+            "url": "https://chromium.googlesource.com/chromium/deps/nasm.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/openh264/src": {
+        "args": {
+            "hash": "sha256-S7dS2IZwt4p4ZrF6K7E5HnwKuI3owU2I7vwtu95uTkE=",
+            "rev": "478e5ab3eca30e600006d5a0a08b176fd34d3bd1",
+            "url": "https://chromium.googlesource.com/external/github.com/cisco/openh264"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/perfetto": {
+        "args": {
+            "hash": "sha256-WXBjGcWZQWrfSQRVv7NfxVv483cf04rNfmXzqyuy9bk=",
+            "rev": "e57316a6ae4e85e9bc8ba82a6c6a93eb5d9a72aa",
+            "url": "https://android.googlesource.com/platform/external/perfetto.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/protobuf-javascript/src": {
+        "args": {
+            "hash": "sha256-TmP6xftUVTD7yML7UEM/DB8bcsL5RFlKPyCpcboD86U=",
+            "rev": "e34549db516f8712f678fcd4bc411613b5cc5295",
+            "url": "https://chromium.googlesource.com/external/github.com/protocolbuffers/protobuf-javascript"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/third_party/re2/src": {
+        "args": {
+            "hash": "sha256-IeANwJlJl45yf8iu/AZNDoiyIvTCZIeK1b74sdCfAIc=",
+            "rev": "6dcd83d60f7944926bfd308cc13979fc53dd69ca",
+            "url": "https://chromium.googlesource.com/external/github.com/google/re2.git"
+        },
+        "fetcher": "fetchFromGitiles"
+    },
+    "src/tools": {
+        "args": {
+            "hash": "sha256-o4Q+uDF+TUDlu/bcjBEn3o3UuF5q9h1Vf/gx16bnlYs=",
+            "rev": "c809c4133185094fbd75508202221ff14fc92f7c",
+            "url": "https://chromium.googlesource.com/chromium/src/tools"
+        },
+        "fetcher": "fetchFromGitiles"
+    }
+}
diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
new file mode 100644
index 000000000000..4b36523276b4
--- /dev/null
+++ b/pkgs/by-name/si/signal-desktop/webrtc.nix
@@ -0,0 +1,79 @@
+{
+  stdenv,
+  lib,
+  ninja,
+  gn,
+  python3,
+  pkg-config,
+  glib,
+  alsa-lib,
+  pulseaudio,
+  writeShellScriptBin,
+  gclient2nix,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "signal-webrtc";
+  version = finalAttrs.gclientDeps."src".path.rev;
+
+  gclientDeps = gclient2nix.importGclientDeps ./webrtc-sources.json;
+  sourceRoot = "src";
+
+  preConfigure = ''
+    echo "$SOURCE_DATE_EPOCH" > build/util/LASTCHANGE.committime
+    echo "generate_location_tags = true" >> build/config/gclient_args.gni
+    substituteInPlace build/toolchain/linux/BUILD.gn \
+      --replace-fail 'toolprefix = "aarch64-linux-gnu-"' 'toolprefix = ""'
+    patchShebangs build/mac/should_use_hermetic_xcode.py
+  '';
+
+  nativeBuildInputs = [
+    gn
+    ninja
+    (writeShellScriptBin "vpython3" ''
+      exec python3 "$@"
+    '')
+    python3
+    pkg-config
+    gclient2nix.gclientUnpackHook
+  ];
+
+  buildInputs = [
+    glib
+    alsa-lib
+    pulseaudio
+  ];
+
+  gnFlags = [
+    ''target_os="linux"''
+    "use_sysroot=false"
+    "is_clang=false"
+    "treat_warnings_as_errors=false"
+
+    # https://github.com/signalapp/ringrtc/blob/main/bin/build-electron
+    "rtc_build_examples=false"
+    "rtc_build_tools=false"
+    "rtc_use_x11=false"
+    "rtc_enable_sctp=false"
+    "rtc_libvpx_build_vp9=true"
+    "rtc_disable_metrics=true"
+    "rtc_disable_trace_events=true"
+    "is_debug=false"
+    "symbol_level=1"
+    "rtc_include_tests=false"
+    "rtc_enable_protobuf=false"
+  ];
+  ninjaFlags = [ "webrtc" ];
+
+  installPhase = ''
+    install -D obj/libwebrtc${stdenv.hostPlatform.extensions.staticLibrary} $out/lib/libwebrtc${stdenv.hostPlatform.extensions.staticLibrary}
+  '';
+
+  meta = {
+    description = "WebRTC library used by Signal";
+    homepage = "https://github.com/SignalApp/webrtc";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6671271001d2..6a5124046aeb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1582,7 +1582,7 @@ mapAliases {
   shipyard = jumppad; # Added 2023-06-06
   siduck76-st = st-snazzy; # Added 2024-12-24
   signal-desktop-beta = throw "signal-desktop-beta has been removed to make the signal-desktop package easier to maintain";
-  signal-desktop = lib.warnOnInstantiate "'signal-desktop' has been renamed to 'signal-desktop-bin'; in the future, 'signal-desktop' will point to 'signal-desktop-source'" signal-desktop-bin; # Added 2025-04-01
+  signal-desktop-source = lib.warnOnInstantiate "'signal-desktop-source' is now exposed at 'signal-desktop'." signal-desktop; # Added 2025-04-16
   sheesy-cli = throw "'sheesy-cli' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
   shout = nodePackages.shout; # Added unknown; moved 2024-10-19
   sky = throw "'sky' has been removed because its upstream website disappeared"; # Added 2024-07-21
