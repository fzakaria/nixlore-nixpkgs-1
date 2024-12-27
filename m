From: "DamiDoug" <75175586+damidoug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-desktop: add aarch64-darwin/x68_64-darwin support.
Date: Fri, 27 Dec 2024 20:34:28 +0000
Message-ID: <368638.patch.735c4af1818c@nixpkgs.nixlore.dev>
In-Reply-To: <368638@nixpkgs.nixlore.dev>
References: <368638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368638/commits/735c4af1818c85d7d064ee8e4ec4d517da210c26
X-GitHub-Login: damidoug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 414 ++++++++++--------
 1 file changed, 227 insertions(+), 187 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 5c0a43804cd6..44c078b6da85 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -1,15 +1,17 @@
 {
-  lib,
   buildNpmPackage,
   cargo,
   copyDesktopItems,
   electron_32,
   fetchFromGitHub,
+  fetchurl,
   glib,
   gnome-keyring,
   gtk3,
   jq,
+  lib,
   libsecret,
+  makeBinaryWrapper,
   makeDesktopItem,
   makeWrapper,
   napi-rs-cli,
@@ -21,202 +23,240 @@
   rustc,
   rustPlatform,
   stdenv,
+  undmg,
 }:
-
 let
-  description = "Secure and free password manager for all of your devices";
-  icon = "bitwarden";
-  electron = electron_32;
-
-  bitwardenDesktopNativeArch =
-    {
-      aarch64 = "arm64";
-      x86_64 = "x64";
-    }
-    .${stdenv.hostPlatform.parsed.cpu.name}
-      or (throw "bitwarden-desktop: unsupported CPU family ${stdenv.hostPlatform.parsed.cpu.name}");
-
-in
-buildNpmPackage rec {
   pname = "bitwarden-desktop";
   version = "2024.12.0";
-
-  src = fetchFromGitHub {
-    owner = "bitwarden";
-    repo = "clients";
-    rev = "desktop-v${version}";
-    hash = "sha256-1XzIrZOTcFEuY/WqPGcFESBAZOiFcHA4ZvGXhDM7a54=";
-  };
-
-  patches = [
-    ./electron-builder-package-lock.patch
-    ./dont-auto-setup-biometrics.patch
-    ./set-exe-path.patch # ensures `app.getPath("exe")` returns our wrapper, not ${electron}/bin/electron
-    ./skip-afterpack.diff # this modifies bin/electron etc., but we wrap read-only bin/electron ourselves
-  ];
-
-  postPatch = ''
-    # remove code under unfree license
-    rm -r bitwarden_license
-
-    substituteInPlace apps/desktop/src/main.ts --replace-fail '%%exePath%%' "$out/bin/bitwarden"
-  '';
-
-  nodejs = nodejs_20;
-
-  makeCacheWritable = true;
-  npmFlags = [
-    "--engine-strict"
-    "--legacy-peer-deps"
-  ];
-  npmWorkspace = "apps/desktop";
-  npmDepsHash = "sha256-EtIcqbubAYN9I9wbw17oHiVshd3GtQayFtdgqWP7Pgg=";
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit pname version src;
-    patches = map (
-      patch:
-      runCommand (builtins.baseNameOf patch) { nativeBuildInputs = [ patchutils_0_4_2 ]; } ''
-        < ${patch} filterdiff -p1 --include=${lib.escapeShellArg cargoRoot}'/*' > $out
-      ''
-    ) patches;
-    patchFlags = [ "-p4" ];
-    sourceRoot = "${src.name}/${cargoRoot}";
-    hash = "sha256-Fh6pbmFof/qIhVETtBA1fGlC45fuu1n7g9hosvmfHZc=";
-  };
-  cargoRoot = "apps/desktop/desktop_native";
-
-  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-
-  nativeBuildInputs = [
-    cargo
-    copyDesktopItems
-    jq
-    makeWrapper
-    napi-rs-cli
-    pkg-config
-    rustc
-    rustPlatform.cargoCheckHook
-    rustPlatform.cargoSetupHook
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    libsecret
-  ];
-
-  preBuild = ''
-    if [[ $(jq --raw-output '.devDependencies.electron' < package.json | grep -E --only-matching '^[0-9]+') != ${lib.escapeShellArg (lib.versions.major electron.version)} ]]; then
-      echo 'ERROR: electron version mismatch'
-      exit 1
-    fi
-
-    pushd apps/desktop/desktop_native/napi
-    npm run build
-    popd
-  '';
-
-  postBuild = ''
-    pushd apps/desktop
-
-    # desktop_native/index.js loads a file of that name regardless of the libc being used
-    mv desktop_native/napi/desktop_napi.* desktop_native/napi/desktop_napi.linux-${bitwardenDesktopNativeArch}-musl.node
-
-    npm exec electron-builder -- \
-      --dir \
-      -c.electronDist=${electron.dist} \
-      -c.electronVersion=${electron.version}
-
-    popd
-  '';
-
-  doCheck = true;
-
-  nativeCheckInputs = [
-    (gnome-keyring.override { useWrappedDaemon = false; })
-  ];
-
-  checkFlags = [
-    "--skip=password::password::tests::test"
-  ];
-
-  preCheck = ''
-    pushd ${cargoRoot}
-    cargoCheckType=release
-    HOME=$(mktemp -d)
-  '';
-
-  postCheck = ''
-    popd
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-
-    pushd apps/desktop/dist/linux-${lib.optionalString stdenv.hostPlatform.isAarch64 "arm64-"}unpacked
-    mkdir -p $out/opt/Bitwarden
-    cp -r locales resources{,.pak} $out/opt/Bitwarden
-    popd
-
-    makeWrapper '${lib.getExe electron}' "$out/bin/bitwarden" \
-      --add-flags $out/opt/Bitwarden/resources/app.asar \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-      --set-default ELECTRON_IS_DEV 0 \
-      --inherit-argv0
-
-    # Extract the polkit policy file from the multiline string in the source code.
-    # This may break in the future but its better than copy-pasting it manually.
-    mkdir -p $out/share/polkit-1/actions/
-    pushd apps/desktop/src/key-management/biometrics
-    awk '/const polkitPolicy = `/{gsub(/^.*`/, ""); print; str=1; next} str{if (/`;/) str=0; gsub(/`;/, ""); print}' biometric.unix.main.ts > $out/share/polkit-1/actions/com.bitwarden.Bitwarden.policy
-    popd
-
-    pushd apps/desktop/resources/icons
-    for icon in *.png; do
-      dir=$out/share/icons/hicolor/"''${icon%.png}"/apps
-      mkdir -p "$dir"
-      cp "$icon" "$dir"/${icon}.png
-    done
-    popd
-
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "bitwarden";
-      exec = "bitwarden %U";
-      inherit icon;
-      comment = description;
-      desktopName = "Bitwarden";
-      categories = [ "Utility" ];
-      mimeTypes = [ "x-scheme-handler/bitwarden" ];
-    })
-  ];
-
-  passthru = {
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--commit"
-        "--version=stable"
-        "--version-regex=^desktop-v(.*)$"
-      ];
-    };
-  };
+  electron = electron_32;
 
   meta = {
-    changelog = "https://github.com/bitwarden/clients/releases/tag/${src.rev}";
-    inherit description;
+    changelog = "https://github.com/bitwarden/clients/releases/tag/desktop-v${version}";
+    description = "Secure and free password manager for all of your devices";
     homepage = "https://bitwarden.com";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ amarshall ];
+    maintainers = with lib.maintainers; [
+      amarshall
+      damidoug
+    ];
     platforms = [
-      "x86_64-linux"
       "aarch64-linux"
+      "aarch64-darwin"
+      "x86_64-darwin"
+      "x86_64-linux"
     ];
     mainProgram = "bitwarden";
   };
-}
+
+  bitwardenDesktopNativeArch =
+    let
+      archMap = {
+        aarch64-linux = "arm64";
+        x86_64-linux = "x64";
+        aarch64-darwin = "arm64";
+        x86_64-darwin = "x64";
+      };
+    in
+    archMap.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  linux = buildNpmPackage rec {
+    inherit
+      pname
+      version
+      meta
+      electron
+      ;
+
+    src = fetchFromGitHub {
+      owner = "bitwarden";
+      repo = "clients";
+      rev = "desktop-v${version}";
+      hash = "sha256-1XzIrZOTcFEuY/WqPGcFESBAZOiFcHA4ZvGXhDM7a54=";
+    };
+
+    patches = [
+      ./electron-builder-package-lock.patch
+      ./dont-auto-setup-biometrics.patch
+      ./set-exe-path.patch # ensures `app.getPath("exe")` returns our wrapper, not ${electron}/bin/electron
+      ./skip-afterpack.diff # this modifies bin/electron etc., but we wrap read-only bin/electron ourselves
+    ];
+
+    postPatch = ''
+      # remove code under unfree license
+      rm -r bitwarden_license
+
+      substituteInPlace apps/desktop/src/main.ts --replace-fail '%%exePath%%' "$out/bin/bitwarden"
+    '';
+
+    nodejs = nodejs_20;
+
+    makeCacheWritable = true;
+    npmFlags = [
+      "--engine-strict"
+      "--legacy-peer-deps"
+    ];
+    npmWorkspace = "apps/desktop";
+    npmDepsHash = "sha256-EtIcqbubAYN9I9wbw17oHiVshd3GtQayFtdgqWP7Pgg=";
+
+    cargoDeps = rustPlatform.fetchCargoVendor {
+      inherit pname version src;
+      patches = map (
+        patch:
+        runCommand (builtins.baseNameOf patch) { nativeBuildInputs = [ patchutils_0_4_2 ]; } ''
+          < ${patch} filterdiff -p1 --include=${lib.escapeShellArg cargoRoot}'/*' > $out
+        ''
+      ) patches;
+      patchFlags = [ "-p4" ];
+      sourceRoot = "${src.name}/${cargoRoot}";
+      hash = "sha256-Fh6pbmFof/qIhVETtBA1fGlC45fuu1n7g9hosvmfHZc=";
+    };
+    cargoRoot = "apps/desktop/desktop_native";
+
+    env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+    nativeBuildInputs = [
+      cargo
+      copyDesktopItems
+      jq
+      makeWrapper
+      napi-rs-cli
+      pkg-config
+      rustc
+      rustPlatform.cargoCheckHook
+      rustPlatform.cargoSetupHook
+    ];
+
+    buildInputs = [
+      glib
+      gtk3
+      libsecret
+    ];
+
+    preBuild = ''
+      if [[ $(jq --raw-output '.devDependencies.electron' < package.json | grep -E --only-matching '^[0-9]+') != ${lib.escapeShellArg (lib.versions.major electron.version)} ]]; then
+        echo 'ERROR: electron version mismatch'
+        exit 1
+      fi
+
+      pushd apps/desktop/desktop_native/napi
+      npm run build
+      popd
+    '';
+
+    postBuild = ''
+      pushd apps/desktop
+
+      # desktop_native/index.js loads a file of that name regardless of the libc being used
+      mv desktop_native/napi/desktop_napi.* desktop_native/napi/desktop_napi.linux-${bitwardenDesktopNativeArch}-musl.node
+
+      npm exec electron-builder -- \
+        --dir \
+        -c.electronDist=${electron.dist} \
+        -c.electronVersion=${electron.version}
+
+      popd
+    '';
+
+    doCheck = true;
+
+    nativeCheckInputs = [
+      (gnome-keyring.override { useWrappedDaemon = false; })
+    ];
+
+    checkFlags = [
+      "--skip=password::password::tests::test"
+    ];
+
+    preCheck = ''
+      pushd ${cargoRoot}
+      cargoCheckType=release
+      HOME=$(mktemp -d)
+    '';
+
+    postCheck = ''
+      popd
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir $out
+
+      pushd apps/desktop/dist/linux-${lib.optionalString stdenv.hostPlatform.isAarch64 "arm64-"}unpacked
+      mkdir -p $out/opt/Bitwarden
+      cp -r locales resources{,.pak} $out/opt/Bitwarden
+      popd
+
+      makeWrapper '${lib.getExe electron}' "$out/bin/bitwarden" \
+        --add-flags $out/opt/Bitwarden/resources/app.asar \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+        --set-default ELECTRON_IS_DEV 0 \
+        --inherit-argv0
+
+      # Extract the polkit policy file from the multiline string in the source code.
+      # This may break in the future but its better than copy-pasting it manually.
+      mkdir -p $out/share/polkit-1/actions/
+      pushd apps/desktop/src/key-management/biometrics
+      awk '/const polkitPolicy = `/{gsub(/^.*`/, ""); print; str=1; next} str{if (/`;/) str=0; gsub(/`;/, ""); print}' biometric.unix.main.ts > $out/share/polkit-1/actions/com.bitwarden.Bitwarden.policy
+      popd
+
+      pushd apps/desktop/resources/icons
+      for icon in *.png; do
+        dir=$out/share/icons/hicolor/"''${icon%.png}"/apps
+        mkdir -p "$dir"
+        cp "$icon" "$dir"/bitwarden.png
+      done
+      popd
+
+      runHook postInstall
+    '';
+
+    desktopItems = [
+      (makeDesktopItem {
+        name = "bitwarden";
+        exec = "bitwarden %U";
+        icon = "";
+        comment = meta.description;
+        desktopName = "Bitwarden";
+        categories = [ "Utility" ];
+        mimeTypes = [ "x-scheme-handler/bitwarden" ];
+      })
+    ];
+
+    passthru = {
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--commit"
+          "--version=stable"
+          "--version-regex=^desktop-v(.*)$"
+        ];
+      };
+    };
+  };
+
+  darwin = stdenv.mkDerivation {
+    inherit pname version;
+
+    src = fetchurl {
+      url = "https://github.com/bitwarden/clients/releases/download/desktop-v${version}/Bitwarden-${version}-universal.dmg";
+      hash = "sha256-lvmlQ0SlVgXGvVe068I08VZz4auqPXpiz0B7YbEP+wk=";
+    };
+
+    sourceRoot = ".";
+
+    nativeBuildInputs = [
+      undmg
+      makeBinaryWrapper
+    ];
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/Applications $out/bin
+      cp -r bitwarden.app $out/Applications
+      makeBinaryWrapper $out/Applications/bitwarden.app/Contents/MacOS/bitwarden $out/bin/bitwarden
+      runHook postInstall
+    '';
+  };
+in
+if stdenv.hostPlatform.isDarwin then darwin else linux
