From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman-desktop: move to by-name
Date: Sun, 09 Mar 2025 17:50:43 +0000
Message-ID: <388484.patch.ec4299919a78@nixpkgs.nixlore.dev>
In-Reply-To: <388484@nixpkgs.nixlore.dev>
References: <388484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388484/commits/ec4299919a7858e925cf7d805051d0e165045b00
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 .../virtualization/podman-desktop/default.nix | 109 -----------------
 .../extension-no-download-podman.patch        |  24 ----
 .../extension-no-download-podman.patch        |  24 ++++
 pkgs/by-name/po/podman-desktop/package.nix    | 112 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   5 -
 5 files changed, 136 insertions(+), 138 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/podman-desktop/default.nix
 delete mode 100644 pkgs/applications/virtualization/podman-desktop/patches/extension-no-download-podman.patch
 create mode 100644 pkgs/by-name/po/podman-desktop/extension-no-download-podman.patch
 create mode 100644 pkgs/by-name/po/podman-desktop/package.nix

diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
deleted file mode 100644
index b1e343aad5ab..000000000000
--- a/pkgs/applications/virtualization/podman-desktop/default.nix
+++ /dev/null
@@ -1,109 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, makeWrapper
-, copyDesktopItems
-, electron
-, nodejs
-, pnpm_9
-, makeDesktopItem
-, autoSignDarwinBinariesHook
-, nix-update-script
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "podman-desktop";
-  version = "1.16.2";
-
-  passthru.updateScript = nix-update-script { };
-
-  src = fetchFromGitHub {
-    owner = "containers";
-    repo = "podman-desktop";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Ekprt+cWuvJck+H1aexIdTDQosBdDsTLlkBgIgd77dk=";
-  };
-
-  pnpmDeps = pnpm_9.fetchDeps {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-pChWWQ5YgekcEsXagv0lWTDNXGKK1EbOgdWF48Nn3Hs=";
-  };
-
-  patches = [
-    # podman should be installed with nix; disable auto-installation
-    ./patches/extension-no-download-podman.patch
-  ];
-
-  ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
-
-  nativeBuildInputs = [
-    nodejs
-    pnpm_9.configHook
-  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    copyDesktopItems
-    makeWrapper
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    autoSignDarwinBinariesHook
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    cp -r ${electron.dist} electron-dist
-    chmod -R u+w electron-dist
-
-    pnpm build
-    ./node_modules/.bin/electron-builder \
-      --dir \
-      --config .electron-builder.config.cjs \
-      -c.electronDist=electron-dist \
-      -c.electronVersion=${electron.version}
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    mv dist/mac*/Podman\ Desktop.app $out/Applications
-  '' + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    mkdir -p "$out/share/lib/podman-desktop"
-    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/podman-desktop"
-
-    install -Dm644 buildResources/icon.svg "$out/share/icons/hicolor/scalable/apps/podman-desktop.svg"
-
-    makeWrapper '${electron}/bin/electron' "$out/bin/podman-desktop" \
-      --add-flags "$out/share/lib/podman-desktop/resources/app.asar" \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
-      --inherit-argv0
-  '' + ''
-
-    runHook postInstall
-  '';
-
-  # see: https://github.com/containers/podman-desktop/blob/main/.flatpak.desktop
-  desktopItems = [
-    (makeDesktopItem {
-      name = "podman-desktop";
-      exec = "podman-desktop %U";
-      icon = "podman-desktop";
-      desktopName = "Podman Desktop";
-      genericName = "Desktop client for podman";
-      comment = finalAttrs.meta.description;
-      categories = [ "Utility" ];
-      startupWMClass = "Podman Desktop";
-    })
-  ];
-
-  meta = {
-    description = "A graphical tool for developing on containers and Kubernetes";
-    homepage = "https://podman-desktop.io";
-    changelog = "https://github.com/containers/podman-desktop/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ booxter panda2134 ];
-    inherit (electron.meta) platforms;
-    mainProgram = "podman-desktop";
-  };
-})
diff --git a/pkgs/applications/virtualization/podman-desktop/patches/extension-no-download-podman.patch b/pkgs/applications/virtualization/podman-desktop/patches/extension-no-download-podman.patch
deleted file mode 100644
index 0fd41fa221c1..000000000000
--- a/pkgs/applications/virtualization/podman-desktop/patches/extension-no-download-podman.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From f6dfc258742d03bd0270e9fded925ffa75cc60b0 Mon Sep 17 00:00:00 2001
-From: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
-Date: Sat, 21 Sep 2024 18:56:02 -0400
-Subject: [PATCH] Don't download podman
-
----
- extensions/podman/packages/extension/package.json | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/extensions/podman/packages/extension/package.json b/extensions/podman/packages/extension/package.json
-index 1824d817f1..d1cc9a5dbf 100644
---- a/extensions/podman/packages/extension/package.json
-+++ b/extensions/podman/packages/extension/package.json
-@@ -369,7 +369,7 @@
-     }
-   },
-   "scripts": {
--    "build": "vite build && tsx ./scripts/download.ts && node ./scripts/build.cjs",
-+    "build": "vite build && node ./scripts/build.cjs",
-     "test": "vitest run --coverage --passWithNoTests",
-     "test:watch": "vitest watch --coverage --passWithNoTests",
-     "watch": "vite build -w"
--- 
-2.46.0
diff --git a/pkgs/by-name/po/podman-desktop/extension-no-download-podman.patch b/pkgs/by-name/po/podman-desktop/extension-no-download-podman.patch
new file mode 100644
index 000000000000..0fd41fa221c1
--- /dev/null
+++ b/pkgs/by-name/po/podman-desktop/extension-no-download-podman.patch
@@ -0,0 +1,24 @@
+From f6dfc258742d03bd0270e9fded925ffa75cc60b0 Mon Sep 17 00:00:00 2001
+From: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
+Date: Sat, 21 Sep 2024 18:56:02 -0400
+Subject: [PATCH] Don't download podman
+
+---
+ extensions/podman/packages/extension/package.json | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/extensions/podman/packages/extension/package.json b/extensions/podman/packages/extension/package.json
+index 1824d817f1..d1cc9a5dbf 100644
+--- a/extensions/podman/packages/extension/package.json
++++ b/extensions/podman/packages/extension/package.json
+@@ -369,7 +369,7 @@
+     }
+   },
+   "scripts": {
+-    "build": "vite build && tsx ./scripts/download.ts && node ./scripts/build.cjs",
++    "build": "vite build && node ./scripts/build.cjs",
+     "test": "vitest run --coverage --passWithNoTests",
+     "test:watch": "vitest watch --coverage --passWithNoTests",
+     "watch": "vite build -w"
+-- 
+2.46.0
diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
new file mode 100644
index 000000000000..6a8d20d75d76
--- /dev/null
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -0,0 +1,112 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeWrapper
+, copyDesktopItems
+, electron_34
+, nodejs
+, pnpm_9
+, makeDesktopItem
+, darwin
+, nix-update-script
+}:
+
+let
+  electron = electron_34;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "podman-desktop";
+  version = "1.16.2";
+
+  passthru.updateScript = nix-update-script { };
+
+  src = fetchFromGitHub {
+    owner = "containers";
+    repo = "podman-desktop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ekprt+cWuvJck+H1aexIdTDQosBdDsTLlkBgIgd77dk=";
+  };
+
+  pnpmDeps = pnpm_9.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-pChWWQ5YgekcEsXagv0lWTDNXGKK1EbOgdWF48Nn3Hs=";
+  };
+
+  patches = [
+    # podman should be installed with nix; disable auto-installation
+    ./extension-no-download-podman.patch
+  ];
+
+  ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  nativeBuildInputs = [
+    nodejs
+    pnpm_9.configHook
+  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    copyDesktopItems
+    makeWrapper
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.autoSignDarwinBinariesHook
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    cp -r ${electron.dist} electron-dist
+    chmod -R u+w electron-dist
+
+    pnpm build
+    ./node_modules/.bin/electron-builder \
+      --dir \
+      --config .electron-builder.config.cjs \
+      -c.electronDist=electron-dist \
+      -c.electronVersion=${electron.version}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    mv dist/mac*/Podman\ Desktop.app $out/Applications
+  '' + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    mkdir -p "$out/share/lib/podman-desktop"
+    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/podman-desktop"
+
+    install -Dm644 buildResources/icon.svg "$out/share/icons/hicolor/scalable/apps/podman-desktop.svg"
+
+    makeWrapper '${electron}/bin/electron' "$out/bin/podman-desktop" \
+      --add-flags "$out/share/lib/podman-desktop/resources/app.asar" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --inherit-argv0
+  '' + ''
+
+    runHook postInstall
+  '';
+
+  # see: https://github.com/containers/podman-desktop/blob/main/.flatpak.desktop
+  desktopItems = [
+    (makeDesktopItem {
+      name = "podman-desktop";
+      exec = "podman-desktop %U";
+      icon = "podman-desktop";
+      desktopName = "Podman Desktop";
+      genericName = "Desktop client for podman";
+      comment = finalAttrs.meta.description;
+      categories = [ "Utility" ];
+      startupWMClass = "Podman Desktop";
+    })
+  ];
+
+  meta = {
+    description = "A graphical tool for developing on containers and Kubernetes";
+    homepage = "https://podman-desktop.io";
+    changelog = "https://github.com/containers/podman-desktop/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ booxter panda2134 ];
+    inherit (electron.meta) platforms;
+    mainProgram = "podman-desktop";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94c4bb31d57c..dda6122650d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4678,11 +4678,6 @@ with pkgs;
 
   podman-compose = python3Packages.callPackage ../applications/virtualization/podman-compose { };
 
-  podman-desktop = callPackage ../applications/virtualization/podman-desktop {
-    inherit (darwin) autoSignDarwinBinariesHook;
-    electron = electron_34;
-  };
-
   polaris = callPackage ../servers/polaris { };
 
   polaris-web = callPackage ../servers/polaris/web.nix { };
