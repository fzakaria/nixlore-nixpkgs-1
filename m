From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] qbittorrent: move to by-name
Date: Fri, 22 Nov 2024 10:43:40 +0000
Message-ID: <358115.patch.d2d419c37fd1@nixpkgs.nixlore.dev>
In-Reply-To: <358115@nixpkgs.nixlore.dev>
References: <358115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358115/commits/d2d419c37fd187f460c72aaed61520710eb1fa13
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/qbittorrent/default.nix    | 96 -------------------
 pkgs/by-name/qb/qbittorrent/package.nix       | 96 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 -
 3 files changed, 96 insertions(+), 99 deletions(-)
 delete mode 100644 pkgs/applications/networking/p2p/qbittorrent/default.nix
 create mode 100644 pkgs/by-name/qb/qbittorrent/package.nix

diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
deleted file mode 100644
index 09cd980538ec..000000000000
--- a/pkgs/applications/networking/p2p/qbittorrent/default.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  apple-sdk_11,
-  boost,
-  cmake,
-  dbus,
-  fetchFromGitHub,
-  guiSupport ? true,
-  lib,
-  libtorrent-rasterbar,
-  nix-update-script,
-  openssl,
-  pkg-config,
-  python3,
-  qt6,
-  stdenv,
-  trackerSearch ? true,
-  webuiSupport ? true,
-  wrapGAppsHook3,
-  zlib,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "qbittorrent" + lib.optionalString (!guiSupport) "-nox";
-  version = "5.0.2";
-
-  src = fetchFromGitHub {
-    owner = "qbittorrent";
-    repo = "qBittorrent";
-    rev = "release-${finalAttrs.version}";
-    hash = "sha256-JIURzAkVNYjHAx8yY0WaKNK4N/z9ndqjk0EXkJH9AzY=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapGAppsHook3
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs =
-    [
-      boost
-      libtorrent-rasterbar
-      openssl
-      qt6.qtbase
-      qt6.qtsvg
-      qt6.qttools
-      zlib
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ]
-    ++ lib.optionals guiSupport [ dbus ]
-    ++ lib.optionals (guiSupport && stdenv.hostPlatform.isLinux) [ qt6.qtwayland ]
-    ++ lib.optionals trackerSearch [ python3 ];
-
-  cmakeFlags =
-    [ "-DVERBOSE_CONFIGURE=ON" ]
-    ++ lib.optionals (!guiSupport) [
-      "-DGUI=OFF"
-      "-DSYSTEMD=ON"
-      "-DSYSTEMD_SERVICES_INSTALL_DIR=${placeholder "out"}/lib/systemd/system"
-    ]
-    ++ lib.optionals (!webuiSupport) [ "-DWEBUI=OFF" ];
-
-  qtWrapperArgs = lib.optionals trackerSearch [ "--prefix PATH : ${lib.makeBinPath [ python3 ]}" ];
-
-  dontWrapGApps = true;
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    APP_NAME=qbittorrent${lib.optionalString (!guiSupport) "-nox"}
-    mkdir -p $out/{Applications,bin}
-    mv $out/$APP_NAME.app $out/Applications
-    makeWrapper $out/{Applications/$APP_NAME.app/Contents/MacOS,bin}/$APP_NAME
-  '';
-
-  preFixup = ''
-    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
-
-  meta = {
-    description = "Featureful free software BitTorrent client";
-    homepage = "https://www.qbittorrent.org";
-    changelog = "https://github.com/qbittorrent/qBittorrent/blob/release-${finalAttrs.version}/Changelog";
-    license = with lib.licenses; [
-      gpl2Only
-      gpl3Only
-    ];
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      Anton-Latukha
-      kashw2
-    ];
-    mainProgram = "qbittorrent" + lib.optionalString (!guiSupport) "-nox";
-  };
-})
diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
new file mode 100644
index 000000000000..09cd980538ec
--- /dev/null
+++ b/pkgs/by-name/qb/qbittorrent/package.nix
@@ -0,0 +1,96 @@
+{
+  apple-sdk_11,
+  boost,
+  cmake,
+  dbus,
+  fetchFromGitHub,
+  guiSupport ? true,
+  lib,
+  libtorrent-rasterbar,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  python3,
+  qt6,
+  stdenv,
+  trackerSearch ? true,
+  webuiSupport ? true,
+  wrapGAppsHook3,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qbittorrent" + lib.optionalString (!guiSupport) "-nox";
+  version = "5.0.2";
+
+  src = fetchFromGitHub {
+    owner = "qbittorrent";
+    repo = "qBittorrent";
+    rev = "release-${finalAttrs.version}";
+    hash = "sha256-JIURzAkVNYjHAx8yY0WaKNK4N/z9ndqjk0EXkJH9AzY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapGAppsHook3
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs =
+    [
+      boost
+      libtorrent-rasterbar
+      openssl
+      qt6.qtbase
+      qt6.qtsvg
+      qt6.qttools
+      zlib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ]
+    ++ lib.optionals guiSupport [ dbus ]
+    ++ lib.optionals (guiSupport && stdenv.hostPlatform.isLinux) [ qt6.qtwayland ]
+    ++ lib.optionals trackerSearch [ python3 ];
+
+  cmakeFlags =
+    [ "-DVERBOSE_CONFIGURE=ON" ]
+    ++ lib.optionals (!guiSupport) [
+      "-DGUI=OFF"
+      "-DSYSTEMD=ON"
+      "-DSYSTEMD_SERVICES_INSTALL_DIR=${placeholder "out"}/lib/systemd/system"
+    ]
+    ++ lib.optionals (!webuiSupport) [ "-DWEBUI=OFF" ];
+
+  qtWrapperArgs = lib.optionals trackerSearch [ "--prefix PATH : ${lib.makeBinPath [ python3 ]}" ];
+
+  dontWrapGApps = true;
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    APP_NAME=qbittorrent${lib.optionalString (!guiSupport) "-nox"}
+    mkdir -p $out/{Applications,bin}
+    mv $out/$APP_NAME.app $out/Applications
+    makeWrapper $out/{Applications/$APP_NAME.app/Contents/MacOS,bin}/$APP_NAME
+  '';
+
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
+
+  meta = {
+    description = "Featureful free software BitTorrent client";
+    homepage = "https://www.qbittorrent.org";
+    changelog = "https://github.com/qbittorrent/qBittorrent/blob/release-${finalAttrs.version}/Changelog";
+    license = with lib.licenses; [
+      gpl2Only
+      gpl3Only
+    ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      Anton-Latukha
+      kashw2
+    ];
+    mainProgram = "qbittorrent" + lib.optionalString (!guiSupport) "-nox";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eecbd8c6e87d..e8625d612398 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15231,9 +15231,6 @@ with pkgs;
 
   pure-maps = libsForQt5.callPackage ../applications/misc/pure-maps { };
 
-  qbittorrent = qt6Packages.callPackage ../applications/networking/p2p/qbittorrent {
-    inherit (darwin.apple_sdk.frameworks) Cocoa;
-  };
   qbittorrent-nox = qbittorrent.override { guiSupport = false; };
 
   qcad = libsForQt5.callPackage ../applications/misc/qcad { };
