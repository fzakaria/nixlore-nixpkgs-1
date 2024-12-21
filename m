From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] element-{web,desktop}: move to pkgs/by-name,
Date: Sat, 21 Dec 2024 04:51:04 +0000
Message-ID: <367004.patch.642de4ffcb5d@nixpkgs.nixlore.dev>
In-Reply-To: <367004@nixpkgs.nixlore.dev>
References: <367004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367004/commits/642de4ffcb5df3b7a7793872c9199b5195a9bf38
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

element-desktop-wayland: drop
(cherry picked from commit 773b01fb272f78516d8f92104ccb6a3f0b0cde60)
---
 .../element/element-desktop.nix               | 173 ------------------
 .../element/element-web-wrapper.nix           |  33 ----
 .../element/element-web.nix                   |  85 ---------
 .../element/keytar/default.nix                |  84 ---------
 .../element/keytar/pin.json                   |   5 -
 .../element/keytar/update.sh                  |  36 ----
 .../instant-messengers/element/pin.nix        |   9 -
 .../element/seshat/default.nix                |  76 --------
 .../element/seshat/pin.json                   |   6 -
 .../element/seshat/update.sh                  |  49 -----
 .../instant-messengers/element/update.sh      |  55 ------
 .../element-desktop/element-desktop-pin.nix   |   7 +
 .../el/element-desktop/keytar/default.nix     |  84 +++++++++
 .../el/element-desktop/keytar/pin.json        |   5 +
 .../el/element-desktop/keytar/update.sh       |  36 ++++
 pkgs/by-name/el/element-desktop/package.nix   | 172 +++++++++++++++++
 .../el/element-desktop/seshat/default.nix     |  76 ++++++++
 .../el/element-desktop/seshat/pin.json        |   6 +
 .../el/element-desktop/seshat/update.sh       |  49 +++++
 pkgs/by-name/el/element-desktop/update.sh     |  65 +++++++
 .../el/element-web-unwrapped/package.nix      |  86 +++++++++
 pkgs/by-name/el/element-web/package.nix       |  33 ++++
 pkgs/top-level/aliases.nix                    |   2 +-
 pkgs/top-level/all-packages.nix               |  14 --
 24 files changed, 620 insertions(+), 626 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/element/element-desktop.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/element/element-web-wrapper.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/element/element-web.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/element/keytar/default.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/element/keytar/pin.json
 delete mode 100755 pkgs/applications/networking/instant-messengers/element/keytar/update.sh
 delete mode 100644 pkgs/applications/networking/instant-messengers/element/pin.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/element/seshat/default.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/element/seshat/pin.json
 delete mode 100755 pkgs/applications/networking/instant-messengers/element/seshat/update.sh
 delete mode 100755 pkgs/applications/networking/instant-messengers/element/update.sh
 create mode 100644 pkgs/by-name/el/element-desktop/element-desktop-pin.nix
 create mode 100644 pkgs/by-name/el/element-desktop/keytar/default.nix
 create mode 100644 pkgs/by-name/el/element-desktop/keytar/pin.json
 create mode 100755 pkgs/by-name/el/element-desktop/keytar/update.sh
 create mode 100644 pkgs/by-name/el/element-desktop/package.nix
 create mode 100644 pkgs/by-name/el/element-desktop/seshat/default.nix
 create mode 100644 pkgs/by-name/el/element-desktop/seshat/pin.json
 create mode 100755 pkgs/by-name/el/element-desktop/seshat/update.sh
 create mode 100755 pkgs/by-name/el/element-desktop/update.sh
 create mode 100644 pkgs/by-name/el/element-web-unwrapped/package.nix
 create mode 100644 pkgs/by-name/el/element-web/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
deleted file mode 100644
index 081911127246..000000000000
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
+++ /dev/null
@@ -1,173 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  makeWrapper,
-  makeDesktopItem,
-  fixup-yarn-lock,
-  yarn,
-  nodejs,
-  fetchYarnDeps,
-  jq,
-  electron_33,
-  element-web,
-  sqlcipher,
-  callPackage,
-  Security,
-  AppKit,
-  CoreServices,
-  desktopToDarwinBundle,
-  useKeytar ? true,
-  # command line arguments which are always set
-  commandLineArgs ? "",
-}:
-
-let
-  pinData = import ./pin.nix;
-  inherit (pinData.hashes) desktopSrcHash desktopYarnHash;
-  executableName = "element-desktop";
-  keytar = callPackage ./keytar { inherit Security AppKit; };
-  seshat = callPackage ./seshat { inherit CoreServices; };
-  electron = electron_33;
-in
-stdenv.mkDerivation (
-  finalAttrs:
-  builtins.removeAttrs pinData [ "hashes" ]
-  // {
-    pname = "element-desktop";
-    name = "${finalAttrs.pname}-${finalAttrs.version}";
-    src = fetchFromGitHub {
-      owner = "element-hq";
-      repo = "element-desktop";
-      rev = "v${finalAttrs.version}";
-      hash = desktopSrcHash;
-    };
-
-    offlineCache = fetchYarnDeps {
-      yarnLock = finalAttrs.src + "/yarn.lock";
-      sha256 = desktopYarnHash;
-    };
-
-    nativeBuildInputs = [
-      yarn
-      fixup-yarn-lock
-      nodejs
-      makeWrapper
-      jq
-    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
-
-    inherit seshat;
-
-    configurePhase = ''
-      runHook preConfigure
-
-      export HOME=$(mktemp -d)
-      yarn config --offline set yarn-offline-mirror $offlineCache
-      fixup-yarn-lock yarn.lock
-      yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
-      patchShebangs node_modules/
-
-      runHook postConfigure
-    '';
-
-    # Only affects unused scripts in $out/share/element/electron/scripts. Also
-    # breaks because there are some `node`-scripts with a `npx`-shebang and
-    # this shouldn't be in the closure just for unused scripts.
-    dontPatchShebangs = true;
-
-    buildPhase = ''
-      runHook preBuild
-
-      yarn --offline run build:ts
-      yarn --offline run i18n
-      yarn --offline run build:res
-
-      rm -rf node_modules/matrix-seshat node_modules/keytar
-      ${lib.optionalString useKeytar "ln -s ${keytar} node_modules/keytar"}
-      ln -s $seshat node_modules/matrix-seshat
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      # resources
-      mkdir -p "$out/share/element"
-      ln -s '${element-web}' "$out/share/element/webapp"
-      cp -r '.' "$out/share/element/electron"
-      cp -r './res/img' "$out/share/element"
-      rm -rf "$out/share/element/electron/node_modules"
-      cp -r './node_modules' "$out/share/element/electron"
-      cp $out/share/element/electron/lib/i18n/strings/en_EN.json $out/share/element/electron/lib/i18n/strings/en-us.json
-      ln -s $out/share/element/electron/lib/i18n/strings/en{-us,}.json
-
-      # icons
-      for icon in $out/share/element/electron/build/icons/*.png; do
-        mkdir -p "$out/share/icons/hicolor/$(basename $icon .png)/apps"
-        ln -s "$icon" "$out/share/icons/hicolor/$(basename $icon .png)/apps/element.png"
-      done
-
-      # desktop item
-      mkdir -p "$out/share"
-      ln -s "${finalAttrs.desktopItem}/share/applications" "$out/share/applications"
-
-      # executable wrapper
-      # LD_PRELOAD workaround for sqlcipher not found: https://github.com/matrix-org/seshat/issues/102
-      makeWrapper '${electron}/bin/electron' "$out/bin/${executableName}" \
-        --set LD_PRELOAD ${sqlcipher}/lib/libsqlcipher.so \
-        --add-flags "$out/share/element/electron" \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
-        --add-flags ${lib.escapeShellArg commandLineArgs}
-
-      runHook postInstall
-    '';
-
-    # The desktop item properties should be kept in sync with data from upstream:
-    # https://github.com/element-hq/element-desktop/blob/develop/package.json
-    desktopItem = makeDesktopItem {
-      name = "element-desktop";
-      exec = "${executableName} %u";
-      icon = "element";
-      desktopName = "Element";
-      genericName = "Matrix Client";
-      comment = finalAttrs.meta.description;
-      categories = [
-        "Network"
-        "InstantMessaging"
-        "Chat"
-      ];
-      startupWMClass = "Element";
-      mimeTypes = [ "x-scheme-handler/element" ];
-    };
-
-    postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-      cp build/icon.icns $out/Applications/Element.app/Contents/Resources/element.icns
-    '';
-
-    passthru = {
-      updateScript = ./update.sh;
-
-      # TL;DR: keytar is optional while seshat isn't.
-      #
-      # This prevents building keytar when `useKeytar` is set to `false`, because
-      # if libsecret is unavailable (e.g. set to `null` or fails to build), then
-      # this package wouldn't even considered for building because
-      # "one of the dependencies failed to build",
-      # although the dependency wouldn't even be used.
-      #
-      # It needs to be `passthru` anyways because other packages do depend on it.
-      inherit keytar;
-    };
-
-    meta = with lib; {
-      description = "A feature-rich client for Matrix.org";
-      homepage = "https://element.io/";
-      changelog = "https://github.com/element-hq/element-desktop/blob/v${finalAttrs.version}/CHANGELOG.md";
-      license = licenses.asl20;
-      maintainers = teams.matrix.members;
-      inherit (electron.meta) platforms;
-      mainProgram = "element-desktop";
-    };
-  }
-)
diff --git a/pkgs/applications/networking/instant-messengers/element/element-web-wrapper.nix b/pkgs/applications/networking/instant-messengers/element/element-web-wrapper.nix
deleted file mode 100644
index 165761f2a25c..000000000000
--- a/pkgs/applications/networking/instant-messengers/element/element-web-wrapper.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  stdenv,
-  jq,
-  element-web-unwrapped,
-  conf ? { },
-}:
-
-if (conf == { }) then
-  element-web-unwrapped
-else
-  stdenv.mkDerivation rec {
-    pname = "${element-web-unwrapped.pname}-wrapped";
-    inherit (element-web-unwrapped) version meta;
-
-    dontUnpack = true;
-
-    nativeBuildInputs = [ jq ];
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out
-      ln -s ${element-web-unwrapped}/* $out
-      rm $out/config.json
-      jq -s '.[0] * $conf' "${element-web-unwrapped}/config.json" --argjson "conf" '${builtins.toJSON conf}' > "$out/config.json"
-
-      runHook postInstall
-    '';
-
-    passthru = {
-      inherit conf;
-    };
-  }
diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
deleted file mode 100644
index 1bfea7162dde..000000000000
--- a/pkgs/applications/networking/instant-messengers/element/element-web.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchYarnDeps
-, jq
-, yarn
-, fixup-yarn-lock
-, nodejs
-, jitsi-meet
-}:
-
-let
-  pinData = import ./pin.nix;
-  inherit (pinData.hashes) webSrcHash webYarnHash;
-  noPhoningHome = {
-    disable_guests = true; # disable automatic guest account registration at matrix.org
-  };
-in
-stdenv.mkDerivation (finalAttrs: builtins.removeAttrs pinData [ "hashes" ] // {
-  pname = "element-web";
-
-  src = fetchFromGitHub {
-    owner = "element-hq";
-    repo = "element-web";
-    rev = "v${finalAttrs.version}";
-    hash = webSrcHash;
-  };
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = finalAttrs.src + "/yarn.lock";
-    sha256 = webYarnHash;
-  };
-
-  nativeBuildInputs = [ yarn fixup-yarn-lock jq nodejs ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    export VERSION=${finalAttrs.version}
-    yarn --offline build:res
-    yarn --offline build:module_system
-    yarn --offline build:bundle
-
-    runHook postBuild
-  '';
-
-  configurePhase = ''
-    runHook preConfigure
-
-    export HOME=$PWD/tmp
-    # with the update of openssl3, some key ciphers are not supported anymore
-    # this flag will allow those codecs again as a workaround
-    # see https://medium.com/the-node-js-collection/node-js-17-is-here-8dba1e14e382#5f07
-    # and https://github.com/element-hq/element-web/issues/21043
-    export NODE_OPTIONS=--openssl-legacy-provider
-    mkdir -p $HOME
-
-    fixup-yarn-lock yarn.lock
-    yarn config --offline set yarn-offline-mirror $offlineCache
-    yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
-    patchShebangs node_modules
-
-    runHook postConfigure
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    cp -R webapp $out
-    tar --extract --to-stdout --file ${jitsi-meet.src} jitsi-meet/libs/external_api.min.js > $out/jitsi_external_api.min.js
-    echo "${finalAttrs.version}" > "$out/version"
-    jq -s '.[0] * $conf' "config.sample.json" --argjson "conf" '${builtins.toJSON noPhoningHome}' > "$out/config.json"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Glossy Matrix collaboration client for the web";
-    homepage = "https://element.io/";
-    changelog = "https://github.com/element-hq/element-web/blob/v${finalAttrs.version}/CHANGELOG.md";
-    maintainers = lib.teams.matrix.members;
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/applications/networking/instant-messengers/element/keytar/default.nix b/pkgs/applications/networking/instant-messengers/element/keytar/default.nix
deleted file mode 100644
index 993bbcd2068f..000000000000
--- a/pkgs/applications/networking/instant-messengers/element/keytar/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nodejs,
-  python3,
-  removeReferencesTo,
-  pkg-config,
-  libsecret,
-  xcbuild,
-  Security,
-  AppKit,
-  fetchNpmDeps,
-  npmHooks,
-}:
-
-let
-  pinData = lib.importJSON ./pin.json;
-
-in
-stdenv.mkDerivation rec {
-  pname = "keytar";
-  inherit (pinData) version;
-
-  src = fetchFromGitHub {
-    owner = "atom";
-    repo = "node-keytar";
-    rev = "v${version}";
-    hash = pinData.srcHash;
-  };
-
-  nativeBuildInputs = [
-    nodejs
-    python3
-    pkg-config
-    npmHooks.npmConfigHook
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin xcbuild;
-
-  buildInputs =
-    lib.optionals (!stdenv.hostPlatform.isDarwin) [ libsecret ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Security
-      AppKit
-    ];
-
-  npmDeps = fetchNpmDeps {
-    inherit src;
-    hash = pinData.npmHash;
-  };
-
-  doCheck = false;
-
-  postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-    pkg-config() { "''${PKG_CONFIG}" "$@"; }
-    export -f pkg-config
-  '';
-
-  # https://nodejs.org/api/os.html#osarch
-  npmFlags = [
-    "--arch=${
-      if stdenv.hostPlatform.parsed.cpu.name == "i686" then
-        "ia32"
-      else if stdenv.hostPlatform.parsed.cpu.name == "x86_64" then
-        "x64"
-      else if stdenv.hostPlatform.parsed.cpu.name == "aarch64" then
-        "arm64"
-      else
-        stdenv.hostPlatform.parsed.cpu.name
-    }"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    shopt -s extglob
-    rm -rf node_modules
-    mkdir -p $out
-    cp -r ./!(build) $out
-    install -D -t $out/build/Release build/Release/keytar.node
-    ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc.cc} $out/build/Release/keytar.node
-    runHook postInstall
-  '';
-
-  disallowedReferences = [ stdenv.cc.cc ];
-}
diff --git a/pkgs/applications/networking/instant-messengers/element/keytar/pin.json b/pkgs/applications/networking/instant-messengers/element/keytar/pin.json
deleted file mode 100644
index 626f5a62ea1d..000000000000
--- a/pkgs/applications/networking/instant-messengers/element/keytar/pin.json
+++ /dev/null
@@ -1,5 +0,0 @@
-{
-  "version": "7.9.0",
-  "srcHash": "sha256-Mnl0Im2hZJXJEtyXb5rgMntekkUAnOG2MN1bwfgh0eg=",
-  "npmHash": "sha256-ldfRWV+HXBdBYO2ZiGbVFSHV4/bMG43U7w+sJ4kpVUY="
-}
diff --git a/pkgs/applications/networking/instant-messengers/element/keytar/update.sh b/pkgs/applications/networking/instant-messengers/element/keytar/update.sh
deleted file mode 100755
index 9b8d014f03c9..000000000000
--- a/pkgs/applications/networking/instant-messengers/element/keytar/update.sh
+++ /dev/null
@@ -1,36 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=../../../../../../ -i bash -p wget prefetch-npm-deps nix-prefetch-github
-
-if [ "$#" -gt 1 ] || [[ "$1" == -* ]]; then
-  echo "Regenerates packaging data for the keytar package."
-  echo "Usage: $0 [git release tag]"
-  exit 1
-fi
-
-version="$1"
-
-set -euo pipefail
-
-if [ -z "$version" ]; then
-  version="$(wget -O- "https://api.github.com/repos/atom/node-keytar/releases?per_page=1" | jq -r '.[0].tag_name')"
-fi
-
-# strip leading "v"
-version="${version#v}"
-
-SRC="https://raw.githubusercontent.com/atom/node-keytar/v$version"
-
-wget "$SRC/package-lock.json"
-wget "$SRC/package.json"
-npm_hash=$(prefetch-npm-deps package-lock.json)
-rm -rf node_modules package.json package-lock.json
-
-src_hash=$(nix-prefetch-github atom node-keytar --rev v${version} | jq -r .hash)
-
-cat > pin.json << EOF
-{
-  "version": "$version",
-  "srcHash": "$src_hash",
-  "npmHash": "$npm_hash"
-}
-EOF
diff --git a/pkgs/applications/networking/instant-messengers/element/pin.nix b/pkgs/applications/networking/instant-messengers/element/pin.nix
deleted file mode 100644
index 7c765a5350d9..000000000000
--- a/pkgs/applications/networking/instant-messengers/element/pin.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-  "version" = "1.11.89";
-  "hashes" = {
-    "desktopSrcHash" = "sha256-vZLM1AIMxDltB+GeQEcYifnaBC1+4wWkotPFuelHxT0=";
-    "desktopYarnHash" = "1n057ic4dzcyg3wfr8jj7vab00jg2d1m38y5zk1kab1pka163f1q";
-    "webSrcHash" = "sha256-ErhxNbe3uM97cmiOLtDeQwJT8RMWD2NKQ+q/VPU9+js=";
-    "webYarnHash" = "1wma1d2z5b1lhlh0vbnp30255gn4hvjpczsprg3s4y30716gsm44";
-  };
-}
diff --git a/pkgs/applications/networking/instant-messengers/element/seshat/default.nix b/pkgs/applications/networking/instant-messengers/element/seshat/default.nix
deleted file mode 100644
index 800650ce5b66..000000000000
--- a/pkgs/applications/networking/instant-messengers/element/seshat/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  rust,
-  sqlcipher,
-  nodejs,
-  python3,
-  yarn,
-  fixup-yarn-lock,
-  CoreServices,
-  fetchYarnDeps,
-  removeReferencesTo,
-}:
-
-let
-  pinData = lib.importJSON ./pin.json;
-
-in
-rustPlatform.buildRustPackage rec {
-  pname = "seshat-node";
-  inherit (pinData) version cargoHash;
-
-  src = fetchFromGitHub {
-    owner = "matrix-org";
-    repo = "seshat";
-    rev = version;
-    hash = pinData.srcHash;
-  };
-
-  sourceRoot = "${src.name}/seshat-node/native";
-
-  nativeBuildInputs = [
-    nodejs
-    python3
-    yarn
-    fixup-yarn-lock
-  ];
-  buildInputs = [ sqlcipher ] ++ lib.optional stdenv.hostPlatform.isDarwin CoreServices;
-
-  npm_config_nodedir = nodejs;
-
-  yarnOfflineCache = fetchYarnDeps {
-    yarnLock = src + "/seshat-node/yarn.lock";
-    sha256 = pinData.yarnHash;
-  };
-
-  buildPhase = ''
-    runHook preBuild
-    cd ..
-    chmod u+w . ./yarn.lock
-    export HOME=$PWD/tmp
-    mkdir -p $HOME
-    yarn config --offline set yarn-offline-mirror $yarnOfflineCache
-    fixup-yarn-lock yarn.lock
-    yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
-    patchShebangs node_modules/
-    node_modules/.bin/neon build --release -- --target ${stdenv.hostPlatform.rust.rustcTarget} -Z unstable-options --out-dir target/release
-    runHook postBuild
-  '';
-
-  doCheck = false;
-
-  installPhase = ''
-    runHook preInstall
-    shopt -s extglob
-    rm -rf native/!(index.node)
-    rm -rf node_modules $HOME
-    cp -r . $out
-    ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc.cc} $out/native/index.node
-    runHook postInstall
-  '';
-
-  disallowedReferences = [ stdenv.cc.cc ];
-}
diff --git a/pkgs/applications/networking/instant-messengers/element/seshat/pin.json b/pkgs/applications/networking/instant-messengers/element/seshat/pin.json
deleted file mode 100644
index f0648d11f2e0..000000000000
--- a/pkgs/applications/networking/instant-messengers/element/seshat/pin.json
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-  "version": "2.3.3",
-  "srcHash": "sha256-HmKHWFoO8TQ9S/RcJnJ3h85/2uSkqGrgLnX82hkux4Q=",
-  "yarnHash": "1cbkv8ap7f8vxl5brzqb86d2dyxg555sz67cldrp0vgnk8sq6ibp",
-  "cargoHash": "sha256-WsgTbQ91aZZV5sIuFVjsccdiXivjtAUC1Zs/4uNk1zU="
-}
diff --git a/pkgs/applications/networking/instant-messengers/element/seshat/update.sh b/pkgs/applications/networking/instant-messengers/element/seshat/update.sh
deleted file mode 100755
index 6e7e75e66bce..000000000000
--- a/pkgs/applications/networking/instant-messengers/element/seshat/update.sh
+++ /dev/null
@@ -1,49 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=../../../../../../ -i bash -p wget prefetch-yarn-deps yarn nix-prefetch nix-prefetch-github
-
-if [ "$#" -gt 1 ] || [[ "$1" == -* ]]; then
-  echo "Regenerates packaging data for the seshat package."
-  echo "Usage: $0 [git release tag]"
-  exit 1
-fi
-
-version="$1"
-
-set -euo pipefail
-
-if [ -z "$version" ]; then
-  version="$(wget -O- "https://api.github.com/repos/matrix-org/seshat/tags" | jq -r '.[] | .name' | sort --version-sort | tail -1)"
-fi
-
-SRC="https://raw.githubusercontent.com/matrix-org/seshat/$version"
-
-tmpdir=$(mktemp -d)
-trap 'rm -rf "$tmpdir"' EXIT
-
-pushd $tmpdir
-wget "$SRC/seshat-node/yarn.lock"
-yarn_hash=$(prefetch-yarn-deps yarn.lock)
-popd
-
-src_hash=$(nix-prefetch-github matrix-org seshat --rev ${version} | jq -r .hash)
-
-cat > pin.json << EOF
-{
-  "version": "$version",
-  "srcHash": "$src_hash",
-  "yarnHash": "$yarn_hash",
-  "cargoHash": "0000000000000000000000000000000000000000000000000000"
-}
-EOF
-
-cargo_hash=$(nix-prefetch "{ sha256 }: (import ../../../../../.. {}).element-desktop.seshat.cargoDeps")
-
-cat > pin.json << EOF
-{
-  "version": "$version",
-  "srcHash": "$src_hash",
-  "yarnHash": "$yarn_hash",
-  "cargoHash": "$cargo_hash"
-}
-EOF
-
diff --git a/pkgs/applications/networking/instant-messengers/element/update.sh b/pkgs/applications/networking/instant-messengers/element/update.sh
deleted file mode 100755
index 2a4ec5fcdec2..000000000000
--- a/pkgs/applications/networking/instant-messengers/element/update.sh
+++ /dev/null
@@ -1,55 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=../../../../../ -i bash -p nix wget prefetch-yarn-deps nix-prefetch-github jq
-
-if [ "$#" -gt 1 ] || [[ "$1" == -* ]]; then
-  echo "Regenerates packaging data for the element packages."
-  echo "Usage: $0 [git release tag]"
-  exit 1
-fi
-
-version="$1"
-
-set -euo pipefail
-
-if [ -z "$version" ]; then
-  version="$(wget -q -O- "https://api.github.com/repos/element-hq/element-desktop/releases?per_page=1" | jq -r '.[0].tag_name')"
-fi
-
-# strip leading "v"
-version="${version#v}"
-
-# Element Web
-web_src="https://raw.githubusercontent.com/element-hq/element-web/v$version"
-web_src_hash=$(nix-prefetch-github element-hq element-web --rev v${version} | jq -r .hash)
-
-web_tmpdir=$(mktemp -d)
-trap 'rm -rf "$web_tmpdir"' EXIT
-
-pushd $web_tmpdir
-wget -q "$web_src/yarn.lock"
-web_yarn_hash=$(prefetch-yarn-deps yarn.lock)
-popd
-
-# Element Desktop
-desktop_src="https://raw.githubusercontent.com/element-hq/element-desktop/v$version"
-desktop_src_hash=$(nix-prefetch-github element-hq element-desktop --rev v${version} | jq -r .hash)
-
-desktop_tmpdir=$(mktemp -d)
-trap 'rm -rf "$desktop_tmpdir"' EXIT
-
-pushd $desktop_tmpdir
-wget -q "$desktop_src/yarn.lock"
-desktop_yarn_hash=$(prefetch-yarn-deps yarn.lock)
-popd
-
-cat > pin.nix << EOF
-{
-  "version" = "$version";
-  "hashes" = {
-    "desktopSrcHash" = "$desktop_src_hash";
-    "desktopYarnHash" = "$desktop_yarn_hash";
-    "webSrcHash" = "$web_src_hash";
-    "webYarnHash" = "$web_yarn_hash";
-  };
-}
-EOF
diff --git a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
new file mode 100644
index 000000000000..ed64279ccb16
--- /dev/null
+++ b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
@@ -0,0 +1,7 @@
+{
+  "version" = "1.11.89";
+  "hashes" = {
+    "desktopSrcHash" = "sha256-vZLM1AIMxDltB+GeQEcYifnaBC1+4wWkotPFuelHxT0=";
+    "desktopYarnHash" = "1n057ic4dzcyg3wfr8jj7vab00jg2d1m38y5zk1kab1pka163f1q";
+  };
+}
diff --git a/pkgs/by-name/el/element-desktop/keytar/default.nix b/pkgs/by-name/el/element-desktop/keytar/default.nix
new file mode 100644
index 000000000000..993bbcd2068f
--- /dev/null
+++ b/pkgs/by-name/el/element-desktop/keytar/default.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nodejs,
+  python3,
+  removeReferencesTo,
+  pkg-config,
+  libsecret,
+  xcbuild,
+  Security,
+  AppKit,
+  fetchNpmDeps,
+  npmHooks,
+}:
+
+let
+  pinData = lib.importJSON ./pin.json;
+
+in
+stdenv.mkDerivation rec {
+  pname = "keytar";
+  inherit (pinData) version;
+
+  src = fetchFromGitHub {
+    owner = "atom";
+    repo = "node-keytar";
+    rev = "v${version}";
+    hash = pinData.srcHash;
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    python3
+    pkg-config
+    npmHooks.npmConfigHook
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin xcbuild;
+
+  buildInputs =
+    lib.optionals (!stdenv.hostPlatform.isDarwin) [ libsecret ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      Security
+      AppKit
+    ];
+
+  npmDeps = fetchNpmDeps {
+    inherit src;
+    hash = pinData.npmHash;
+  };
+
+  doCheck = false;
+
+  postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+    pkg-config() { "''${PKG_CONFIG}" "$@"; }
+    export -f pkg-config
+  '';
+
+  # https://nodejs.org/api/os.html#osarch
+  npmFlags = [
+    "--arch=${
+      if stdenv.hostPlatform.parsed.cpu.name == "i686" then
+        "ia32"
+      else if stdenv.hostPlatform.parsed.cpu.name == "x86_64" then
+        "x64"
+      else if stdenv.hostPlatform.parsed.cpu.name == "aarch64" then
+        "arm64"
+      else
+        stdenv.hostPlatform.parsed.cpu.name
+    }"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    shopt -s extglob
+    rm -rf node_modules
+    mkdir -p $out
+    cp -r ./!(build) $out
+    install -D -t $out/build/Release build/Release/keytar.node
+    ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc.cc} $out/build/Release/keytar.node
+    runHook postInstall
+  '';
+
+  disallowedReferences = [ stdenv.cc.cc ];
+}
diff --git a/pkgs/by-name/el/element-desktop/keytar/pin.json b/pkgs/by-name/el/element-desktop/keytar/pin.json
new file mode 100644
index 000000000000..626f5a62ea1d
--- /dev/null
+++ b/pkgs/by-name/el/element-desktop/keytar/pin.json
@@ -0,0 +1,5 @@
+{
+  "version": "7.9.0",
+  "srcHash": "sha256-Mnl0Im2hZJXJEtyXb5rgMntekkUAnOG2MN1bwfgh0eg=",
+  "npmHash": "sha256-ldfRWV+HXBdBYO2ZiGbVFSHV4/bMG43U7w+sJ4kpVUY="
+}
diff --git a/pkgs/by-name/el/element-desktop/keytar/update.sh b/pkgs/by-name/el/element-desktop/keytar/update.sh
new file mode 100755
index 000000000000..9b8d014f03c9
--- /dev/null
+++ b/pkgs/by-name/el/element-desktop/keytar/update.sh
@@ -0,0 +1,36 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=../../../../../../ -i bash -p wget prefetch-npm-deps nix-prefetch-github
+
+if [ "$#" -gt 1 ] || [[ "$1" == -* ]]; then
+  echo "Regenerates packaging data for the keytar package."
+  echo "Usage: $0 [git release tag]"
+  exit 1
+fi
+
+version="$1"
+
+set -euo pipefail
+
+if [ -z "$version" ]; then
+  version="$(wget -O- "https://api.github.com/repos/atom/node-keytar/releases?per_page=1" | jq -r '.[0].tag_name')"
+fi
+
+# strip leading "v"
+version="${version#v}"
+
+SRC="https://raw.githubusercontent.com/atom/node-keytar/v$version"
+
+wget "$SRC/package-lock.json"
+wget "$SRC/package.json"
+npm_hash=$(prefetch-npm-deps package-lock.json)
+rm -rf node_modules package.json package-lock.json
+
+src_hash=$(nix-prefetch-github atom node-keytar --rev v${version} | jq -r .hash)
+
+cat > pin.json << EOF
+{
+  "version": "$version",
+  "srcHash": "$src_hash",
+  "npmHash": "$npm_hash"
+}
+EOF
diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
new file mode 100644
index 000000000000..f05252553d68
--- /dev/null
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -0,0 +1,172 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  makeDesktopItem,
+  fixup-yarn-lock,
+  yarn,
+  nodejs,
+  fetchYarnDeps,
+  jq,
+  electron_33,
+  element-web,
+  sqlcipher,
+  callPackage,
+  darwin,
+  desktopToDarwinBundle,
+  useKeytar ? true,
+  # command line arguments which are always set
+  commandLineArgs ? "",
+}:
+
+let
+  pinData = import ./element-desktop-pin.nix;
+  inherit (pinData.hashes) desktopSrcHash desktopYarnHash;
+  executableName = "element-desktop";
+  keytar = callPackage ./keytar { inherit (darwin.apple_sdk.frameworks) Security AppKit; };
+  seshat = callPackage ./seshat { inherit (darwin.apple_sdk.frameworks) CoreServices; };
+  electron = electron_33;
+in
+stdenv.mkDerivation (
+  finalAttrs:
+  builtins.removeAttrs pinData [ "hashes" ]
+  // {
+    pname = "element-desktop";
+    name = "${finalAttrs.pname}-${finalAttrs.version}";
+    src = fetchFromGitHub {
+      owner = "element-hq";
+      repo = "element-desktop";
+      rev = "v${finalAttrs.version}";
+      hash = desktopSrcHash;
+    };
+
+    offlineCache = fetchYarnDeps {
+      yarnLock = finalAttrs.src + "/yarn.lock";
+      sha256 = desktopYarnHash;
+    };
+
+    nativeBuildInputs = [
+      yarn
+      fixup-yarn-lock
+      nodejs
+      makeWrapper
+      jq
+    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+
+    inherit seshat;
+
+    configurePhase = ''
+      runHook preConfigure
+
+      export HOME=$(mktemp -d)
+      yarn config --offline set yarn-offline-mirror $offlineCache
+      fixup-yarn-lock yarn.lock
+      yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
+      patchShebangs node_modules/
+
+      runHook postConfigure
+    '';
+
+    # Only affects unused scripts in $out/share/element/electron/scripts. Also
+    # breaks because there are some `node`-scripts with a `npx`-shebang and
+    # this shouldn't be in the closure just for unused scripts.
+    dontPatchShebangs = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      yarn --offline run build:ts
+      yarn --offline run i18n
+      yarn --offline run build:res
+
+      rm -rf node_modules/matrix-seshat node_modules/keytar
+      ${lib.optionalString useKeytar "ln -s ${keytar} node_modules/keytar"}
+      ln -s $seshat node_modules/matrix-seshat
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      # resources
+      mkdir -p "$out/share/element"
+      ln -s '${element-web}' "$out/share/element/webapp"
+      cp -r '.' "$out/share/element/electron"
+      cp -r './res/img' "$out/share/element"
+      rm -rf "$out/share/element/electron/node_modules"
+      cp -r './node_modules' "$out/share/element/electron"
+      cp $out/share/element/electron/lib/i18n/strings/en_EN.json $out/share/element/electron/lib/i18n/strings/en-us.json
+      ln -s $out/share/element/electron/lib/i18n/strings/en{-us,}.json
+
+      # icons
+      for icon in $out/share/element/electron/build/icons/*.png; do
+        mkdir -p "$out/share/icons/hicolor/$(basename $icon .png)/apps"
+        ln -s "$icon" "$out/share/icons/hicolor/$(basename $icon .png)/apps/element.png"
+      done
+
+      # desktop item
+      mkdir -p "$out/share"
+      ln -s "${finalAttrs.desktopItem}/share/applications" "$out/share/applications"
+
+      # executable wrapper
+      # LD_PRELOAD workaround for sqlcipher not found: https://github.com/matrix-org/seshat/issues/102
+      makeWrapper '${electron}/bin/electron' "$out/bin/${executableName}" \
+        --set LD_PRELOAD ${sqlcipher}/lib/libsqlcipher.so \
+        --add-flags "$out/share/element/electron" \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
+        --add-flags ${lib.escapeShellArg commandLineArgs}
+
+      runHook postInstall
+    '';
+
+    # The desktop item properties should be kept in sync with data from upstream:
+    # https://github.com/element-hq/element-desktop/blob/develop/package.json
+    desktopItem = makeDesktopItem {
+      name = "element-desktop";
+      exec = "${executableName} %u";
+      icon = "element";
+      desktopName = "Element";
+      genericName = "Matrix Client";
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Network"
+        "InstantMessaging"
+        "Chat"
+      ];
+      startupWMClass = "Element";
+      mimeTypes = [ "x-scheme-handler/element" ];
+    };
+
+    postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      cp build/icon.icns $out/Applications/Element.app/Contents/Resources/element.icns
+    '';
+
+    passthru = {
+      # run with: nix-shell ./maintainers/scripts/update.nix --argstr package element-desktop
+      updateScript = ./update.sh;
+
+      # TL;DR: keytar is optional while seshat isn't.
+      #
+      # This prevents building keytar when `useKeytar` is set to `false`, because
+      # if libsecret is unavailable (e.g. set to `null` or fails to build), then
+      # this package wouldn't even considered for building because
+      # "one of the dependencies failed to build",
+      # although the dependency wouldn't even be used.
+      #
+      # It needs to be `passthru` anyways because other packages do depend on it.
+      inherit keytar;
+    };
+
+    meta = with lib; {
+      description = "A feature-rich client for Matrix.org";
+      homepage = "https://element.io/";
+      changelog = "https://github.com/element-hq/element-desktop/blob/v${finalAttrs.version}/CHANGELOG.md";
+      license = licenses.asl20;
+      maintainers = teams.matrix.members;
+      inherit (electron.meta) platforms;
+      mainProgram = "element-desktop";
+    };
+  }
+)
diff --git a/pkgs/by-name/el/element-desktop/seshat/default.nix b/pkgs/by-name/el/element-desktop/seshat/default.nix
new file mode 100644
index 000000000000..800650ce5b66
--- /dev/null
+++ b/pkgs/by-name/el/element-desktop/seshat/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  rust,
+  sqlcipher,
+  nodejs,
+  python3,
+  yarn,
+  fixup-yarn-lock,
+  CoreServices,
+  fetchYarnDeps,
+  removeReferencesTo,
+}:
+
+let
+  pinData = lib.importJSON ./pin.json;
+
+in
+rustPlatform.buildRustPackage rec {
+  pname = "seshat-node";
+  inherit (pinData) version cargoHash;
+
+  src = fetchFromGitHub {
+    owner = "matrix-org";
+    repo = "seshat";
+    rev = version;
+    hash = pinData.srcHash;
+  };
+
+  sourceRoot = "${src.name}/seshat-node/native";
+
+  nativeBuildInputs = [
+    nodejs
+    python3
+    yarn
+    fixup-yarn-lock
+  ];
+  buildInputs = [ sqlcipher ] ++ lib.optional stdenv.hostPlatform.isDarwin CoreServices;
+
+  npm_config_nodedir = nodejs;
+
+  yarnOfflineCache = fetchYarnDeps {
+    yarnLock = src + "/seshat-node/yarn.lock";
+    sha256 = pinData.yarnHash;
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    cd ..
+    chmod u+w . ./yarn.lock
+    export HOME=$PWD/tmp
+    mkdir -p $HOME
+    yarn config --offline set yarn-offline-mirror $yarnOfflineCache
+    fixup-yarn-lock yarn.lock
+    yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
+    patchShebangs node_modules/
+    node_modules/.bin/neon build --release -- --target ${stdenv.hostPlatform.rust.rustcTarget} -Z unstable-options --out-dir target/release
+    runHook postBuild
+  '';
+
+  doCheck = false;
+
+  installPhase = ''
+    runHook preInstall
+    shopt -s extglob
+    rm -rf native/!(index.node)
+    rm -rf node_modules $HOME
+    cp -r . $out
+    ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc.cc} $out/native/index.node
+    runHook postInstall
+  '';
+
+  disallowedReferences = [ stdenv.cc.cc ];
+}
diff --git a/pkgs/by-name/el/element-desktop/seshat/pin.json b/pkgs/by-name/el/element-desktop/seshat/pin.json
new file mode 100644
index 000000000000..f0648d11f2e0
--- /dev/null
+++ b/pkgs/by-name/el/element-desktop/seshat/pin.json
@@ -0,0 +1,6 @@
+{
+  "version": "2.3.3",
+  "srcHash": "sha256-HmKHWFoO8TQ9S/RcJnJ3h85/2uSkqGrgLnX82hkux4Q=",
+  "yarnHash": "1cbkv8ap7f8vxl5brzqb86d2dyxg555sz67cldrp0vgnk8sq6ibp",
+  "cargoHash": "sha256-WsgTbQ91aZZV5sIuFVjsccdiXivjtAUC1Zs/4uNk1zU="
+}
diff --git a/pkgs/by-name/el/element-desktop/seshat/update.sh b/pkgs/by-name/el/element-desktop/seshat/update.sh
new file mode 100755
index 000000000000..6e7e75e66bce
--- /dev/null
+++ b/pkgs/by-name/el/element-desktop/seshat/update.sh
@@ -0,0 +1,49 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -I nixpkgs=../../../../../../ -i bash -p wget prefetch-yarn-deps yarn nix-prefetch nix-prefetch-github
+
+if [ "$#" -gt 1 ] || [[ "$1" == -* ]]; then
+  echo "Regenerates packaging data for the seshat package."
+  echo "Usage: $0 [git release tag]"
+  exit 1
+fi
+
+version="$1"
+
+set -euo pipefail
+
+if [ -z "$version" ]; then
+  version="$(wget -O- "https://api.github.com/repos/matrix-org/seshat/tags" | jq -r '.[] | .name' | sort --version-sort | tail -1)"
+fi
+
+SRC="https://raw.githubusercontent.com/matrix-org/seshat/$version"
+
+tmpdir=$(mktemp -d)
+trap 'rm -rf "$tmpdir"' EXIT
+
+pushd $tmpdir
+wget "$SRC/seshat-node/yarn.lock"
+yarn_hash=$(prefetch-yarn-deps yarn.lock)
+popd
+
+src_hash=$(nix-prefetch-github matrix-org seshat --rev ${version} | jq -r .hash)
+
+cat > pin.json << EOF
+{
+  "version": "$version",
+  "srcHash": "$src_hash",
+  "yarnHash": "$yarn_hash",
+  "cargoHash": "0000000000000000000000000000000000000000000000000000"
+}
+EOF
+
+cargo_hash=$(nix-prefetch "{ sha256 }: (import ../../../../../.. {}).element-desktop.seshat.cargoDeps")
+
+cat > pin.json << EOF
+{
+  "version": "$version",
+  "srcHash": "$src_hash",
+  "yarnHash": "$yarn_hash",
+  "cargoHash": "$cargo_hash"
+}
+EOF
+
diff --git a/pkgs/by-name/el/element-desktop/update.sh b/pkgs/by-name/el/element-desktop/update.sh
new file mode 100755
index 000000000000..20251b2644a4
--- /dev/null
+++ b/pkgs/by-name/el/element-desktop/update.sh
@@ -0,0 +1,65 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix wget prefetch-yarn-deps nix-prefetch-github jq
+
+if [ "$#" -gt 1 ] || [[ "$1" == -* ]]; then
+  echo "Regenerates packaging data for the element packages."
+  echo "Usage: $0 [git release tag]"
+  exit 1
+fi
+
+version="$1"
+
+set -euo pipefail
+
+if [ -z "$version" ]; then
+  version="$(wget -q -O- "https://api.github.com/repos/element-hq/element-desktop/releases?per_page=1" | jq -r '.[0].tag_name')"
+fi
+
+# strip leading "v"
+version="${version#v}"
+
+# Element Web
+web_src="https://raw.githubusercontent.com/element-hq/element-web/v$version"
+web_src_hash=$(nix-prefetch-github element-hq element-web --rev v${version} | jq -r .hash)
+
+cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1
+
+web_tmpdir=$(mktemp -d)
+trap 'rm -rf "$web_tmpdir"' EXIT
+
+pushd $web_tmpdir
+wget -q "$web_src/yarn.lock"
+web_yarn_hash=$(prefetch-yarn-deps yarn.lock)
+popd
+
+# Element Desktop
+desktop_src="https://raw.githubusercontent.com/element-hq/element-desktop/v$version"
+desktop_src_hash=$(nix-prefetch-github element-hq element-desktop --rev v${version} | jq -r .hash)
+
+desktop_tmpdir=$(mktemp -d)
+trap 'rm -rf "$desktop_tmpdir"' EXIT
+
+pushd $desktop_tmpdir
+wget -q "$desktop_src/yarn.lock"
+desktop_yarn_hash=$(prefetch-yarn-deps yarn.lock)
+popd
+
+cat > ../element-web-unwrapped/element-web-pin.nix << EOF
+{
+  "version" = "$version";
+  "hashes" = {
+    "webSrcHash" = "$web_src_hash";
+    "webYarnHash" = "$web_yarn_hash";
+  };
+}
+EOF
+
+cat > element-desktop-pin.nix << EOF
+{
+  "version" = "$version";
+  "hashes" = {
+    "desktopSrcHash" = "$desktop_src_hash";
+    "desktopYarnHash" = "$desktop_yarn_hash";
+  };
+}
+EOF
diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
new file mode 100644
index 000000000000..9a7ced0e8d51
--- /dev/null
+++ b/pkgs/by-name/el/element-web-unwrapped/package.nix
@@ -0,0 +1,86 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchYarnDeps
+, jq
+, yarn
+, fixup-yarn-lock
+, nodejs
+, jitsi-meet
+}:
+
+let
+  pinData = import ./element-web-pin.nix;
+  inherit (pinData.hashes) webSrcHash webYarnHash;
+  noPhoningHome = {
+    disable_guests = true; # disable automatic guest account registration at matrix.org
+  };
+in
+stdenv.mkDerivation (finalAttrs: builtins.removeAttrs pinData [ "hashes" ] // {
+  pname = "element-web";
+
+  src = fetchFromGitHub {
+    owner = "element-hq";
+    repo = "element-web";
+    rev = "v${finalAttrs.version}";
+    hash = webSrcHash;
+  };
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = finalAttrs.src + "/yarn.lock";
+    sha256 = webYarnHash;
+  };
+
+  nativeBuildInputs = [ yarn fixup-yarn-lock jq nodejs ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    export VERSION=${finalAttrs.version}
+    yarn --offline build:res
+    yarn --offline build:module_system
+    yarn --offline build:bundle
+
+    runHook postBuild
+  '';
+
+  configurePhase = ''
+    runHook preConfigure
+
+    export HOME=$PWD/tmp
+    # with the update of openssl3, some key ciphers are not supported anymore
+    # this flag will allow those codecs again as a workaround
+    # see https://medium.com/the-node-js-collection/node-js-17-is-here-8dba1e14e382#5f07
+    # and https://github.com/element-hq/element-web/issues/21043
+    export NODE_OPTIONS=--openssl-legacy-provider
+    mkdir -p $HOME
+
+    fixup-yarn-lock yarn.lock
+    yarn config --offline set yarn-offline-mirror $offlineCache
+    yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
+    patchShebangs node_modules
+
+    runHook postConfigure
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -R webapp $out
+    tar --extract --to-stdout --file ${jitsi-meet.src} jitsi-meet/libs/external_api.min.js > $out/jitsi_external_api.min.js
+    echo "${finalAttrs.version}" > "$out/version"
+    jq -s '.[0] * $conf' "config.sample.json" --argjson "conf" '${builtins.toJSON noPhoningHome}' > "$out/config.json"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Glossy Matrix collaboration client for the web";
+    homepage = "https://element.io/";
+    changelog = "https://github.com/element-hq/element-web/blob/v${finalAttrs.version}/CHANGELOG.md";
+    maintainers = lib.teams.matrix.members;
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+  };
+})
+
diff --git a/pkgs/by-name/el/element-web/package.nix b/pkgs/by-name/el/element-web/package.nix
new file mode 100644
index 000000000000..165761f2a25c
--- /dev/null
+++ b/pkgs/by-name/el/element-web/package.nix
@@ -0,0 +1,33 @@
+{
+  stdenv,
+  jq,
+  element-web-unwrapped,
+  conf ? { },
+}:
+
+if (conf == { }) then
+  element-web-unwrapped
+else
+  stdenv.mkDerivation rec {
+    pname = "${element-web-unwrapped.pname}-wrapped";
+    inherit (element-web-unwrapped) version meta;
+
+    dontUnpack = true;
+
+    nativeBuildInputs = [ jq ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      ln -s ${element-web-unwrapped}/* $out
+      rm $out/config.json
+      jq -s '.[0] * $conf' "${element-web-unwrapped}/config.json" --argjson "conf" '${builtins.toJSON conf}' > "$out/config.json"
+
+      runHook postInstall
+    '';
+
+    passthru = {
+      inherit conf;
+    };
+  }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 49b49851535a..ba725196746f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -311,7 +311,7 @@ mapAliases {
   edUnstable = throw "edUnstable was removed; use ed instead"; # Added 2024-07-01
   elasticsearch7Plugins = elasticsearchPlugins;
 
-  # Electron
+  element-desktop-wayland = throw "element-desktop-wayland has been removed. Consider setting NIXOS_OZONE_WL=1 via 'environment.sessionVariables' instead"; # Added 2024-12-17
 
 
   elixir_ls = elixir-ls; # Added 2023-03-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3d5c82644e3d..25131feee019 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2326,20 +2326,6 @@ with pkgs;
 
   electronplayer = callPackage ../applications/video/electronplayer/electronplayer.nix { };
 
-  element-desktop = callPackage ../applications/networking/instant-messengers/element/element-desktop.nix {
-    inherit (darwin.apple_sdk.frameworks) Security AppKit CoreServices;
-  };
-  element-desktop-wayland = writeScriptBin "element-desktop" ''
-    #!/bin/sh
-    NIXOS_OZONE_WL=1 exec ${element-desktop}/bin/element-desktop "$@"
-  '';
-
-  element-web-unwrapped = callPackage ../applications/networking/instant-messengers/element/element-web.nix { };
-
-  element-web = callPackage ../applications/networking/instant-messengers/element/element-web-wrapper.nix {
-    conf = config.element-web.conf or { };
-  };
-
   elm-github-install = callPackage ../tools/package-management/elm-github-install { };
 
   espanso-wayland = espanso.override {
