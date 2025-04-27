From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shogihome: init at 1.22.1
Date: Sun, 27 Apr 2025 05:07:47 +0000
Message-ID: <402203.patch.bdd3fbac1f59@nixpkgs.nixlore.dev>
In-Reply-To: <402203@nixpkgs.nixlore.dev>
References: <402203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402203/commits/bdd3fbac1f59a732f8bf65c20baa130747cb95c1
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../shogihome/electron-builder-config.patch   |  51 +++++++
 pkgs/by-name/sh/shogihome/package.nix         | 136 ++++++++++++++++++
 2 files changed, 187 insertions(+)
 create mode 100644 pkgs/by-name/sh/shogihome/electron-builder-config.patch
 create mode 100644 pkgs/by-name/sh/shogihome/package.nix

diff --git a/pkgs/by-name/sh/shogihome/electron-builder-config.patch b/pkgs/by-name/sh/shogihome/electron-builder-config.patch
new file mode 100644
index 000000000000..d06eb5ab6988
--- /dev/null
+++ b/pkgs/by-name/sh/shogihome/electron-builder-config.patch
@@ -0,0 +1,51 @@
+diff --git a/scripts/build.mjs b/scripts/build.mjs
+index ba5c7f60..2c454446 100644
+--- a/scripts/build.mjs
++++ b/scripts/build.mjs
+@@ -1,14 +1,11 @@
+ /* eslint-disable no-console */
+-import * as builder from "electron-builder";
+ import fs from "node:fs";
+ 
+-const target = process.argv[2];
+-
+ /**
+  * @type {import('electron-builder').Configuration}
+  * @see https://www.electron.build/configuration/configuration
+  */
+-const config = {
++export default {
+   productName: "ShogiHome",
+   extraMetadata: {
+     main: "dist/packed/background.js",
+@@ -73,7 +70,7 @@ const config = {
+     },
+   },
+   linux: {
+-    target: "AppImage",
++    target: "dir",
+     fileAssociations: [
+       { name: "KIF", ext: "kif" },
+       { name: "KIFU", ext: "kifu" },
+@@ -85,21 +82,3 @@ const config = {
+   },
+   publish: null,
+ };
+-
+-switch (target) {
+-  case "portable":
+-    config.win.target = "portable";
+-    break;
+-}
+-
+-builder
+-  .build({
+-    universal: process.platform === "darwin",
+-    config,
+-  })
+-  .then((result) => {
+-    console.log(JSON.stringify(result));
+-  })
+-  .catch((error) => {
+-    throw error;
+-  });
diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
new file mode 100644
index 000000000000..4a4043b67ff6
--- /dev/null
+++ b/pkgs/by-name/sh/shogihome/package.nix
@@ -0,0 +1,136 @@
+{
+  lib,
+  stdenv,
+  buildNpmPackage,
+  fetchFromGitHub,
+  makeWrapper,
+  electron_35,
+  vulkan-loader,
+  makeDesktopItem,
+  copyDesktopItems,
+  commandLineArgs ? [ ],
+  nix-update-script,
+}:
+
+let
+  electron = electron_35;
+in
+buildNpmPackage (finalAttrs: {
+  pname = "shogihome";
+  version = "1.22.1";
+
+  src = fetchFromGitHub {
+    owner = "sunfish-shogi";
+    repo = "shogihome";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vVKdaFKOx4xm4BK+AjVr4cEDOHpOjOe58k2wUAhB9XA=";
+  };
+
+  npmDepsHash = "sha256-OS5DR+24F98ICgQ6zL4VD231Rd5JB/gJKl+qNfnP3PE=";
+
+  patches = [
+    ./electron-builder-config.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace package.json \
+      --replace-fail 'npm run install:esbuild && ' "" \
+      --replace-fail 'npm run install:electron && ' ""
+  '';
+
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+    npm_config_build_from_source = "true";
+  };
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  makeCacheWritable = true;
+
+  dontNpmBuild = true;
+
+  buildPhase =
+    ''
+      runHook preBuild
+
+      cp -r ${electron.dist} electron-dist
+      chmod -R u+w electron-dist
+    ''
+    # Electron builder complains about symlink in electron-dist
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      rm electron-dist/libvulkan.so.1
+      cp '${lib.getLib vulkan-loader}/lib/libvulkan.so.1' electron-dist
+    ''
+    + ''
+      npm run electron:pack
+
+      ./node_modules/.bin/electron-builder \
+          --dir \
+          --config scripts/build.mjs \
+          -c.electronDist=electron-dist \
+          -c.electronVersion=${electron.version}
+
+      runHook postBuild
+    '';
+
+  installPhase =
+    ''
+      runHook preInstall
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      mkdir -p "$out/share/lib/shogihome"
+      cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/shogihome"
+
+      install -Dm444 'docs/icon.svg' "$out/share/icons/hicolor/scalable/apps/shogihome.svg"
+
+      makeWrapper '${lib.getExe electron}' "$out/bin/shogihome" \
+        --add-flags "$out/share/lib/shogihome/resources/app.asar" \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+        --add-flags ${lib.escapeShellArgs commandLineArgs} \
+        --inherit-argv0
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p "$out/Applications"
+      mv dist/mac*/ShogiHome.app "$out/Applications"
+    ''
+    + ''
+      runHook postInstall
+    '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "shogihome";
+      exec = "shogihome %U";
+      icon = "shogihome";
+      desktopName = "ShogiHome";
+      genericName = "Shogi Frontend";
+      comment = finalAttrs.meta.description;
+      categories = [ "Game" ];
+      startupWMClass = "ShogiHome";
+    })
+  ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex=^v([\\d\\.]+)$"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Shogi frontend supporting USI engines";
+    homepage = "https://sunfish-shogi.github.io/shogihome/";
+    license = with lib.licenses; [
+      mit
+      asl20 # for icons
+    ];
+    maintainers = with lib.maintainers; [
+      kachick
+    ];
+    mainProgram = "shogihome";
+  };
+})
