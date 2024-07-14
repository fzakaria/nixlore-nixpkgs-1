From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lomiri.teleports: init at 1.20
Date: Sun, 14 Jul 2024 16:48:25 +0000
Message-ID: <327152.patch.190a65a4c6f0@nixpkgs.nixlore.dev>
In-Reply-To: <327152@nixpkgs.nixlore.dev>
References: <327152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327152/commits/190a65a4c6f09a763233d48da87c31cdc36cae20
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eabb70aad5518086d268afcd78e40929d21bc110)
---
 .../lomiri/applications/teleports/default.nix | 131 ++++++++++++++++++
 pkgs/desktops/lomiri/default.nix              |   1 +
 2 files changed, 132 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/applications/teleports/default.nix

diff --git a/pkgs/desktops/lomiri/applications/teleports/default.nix b/pkgs/desktops/lomiri/applications/teleports/default.nix
new file mode 100644
index 000000000000..7f58ea5b9abf
--- /dev/null
+++ b/pkgs/desktops/lomiri/applications/teleports/default.nix
@@ -0,0 +1,131 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchFromGitLab,
+  fetchpatch,
+  gitUpdater,
+  cmake,
+  content-hub,
+  intltool,
+  lomiri-indicator-network,
+  lomiri-push-qml,
+  lomiri-thumbnailer,
+  lomiri-ui-toolkit,
+  pkg-config,
+  qqc2-suru-style,
+  qtbase,
+  qtmultimedia,
+  qtpositioning,
+  qtquickcontrols2,
+  quazip,
+  quickflux,
+  rlottie,
+  rlottie-qml,
+  tdlib,
+  wrapQtAppsHook,
+}:
+
+let
+  tdlib-1811 = tdlib.overrideAttrs (
+    oa: fa: {
+      version = "1.8.11";
+      src = fetchFromGitHub {
+        owner = "tdlib";
+        repo = "td";
+        rev = "3179d35694a28267a0b6273fc9b5bdce3b6b1235";
+        hash = "sha256-XvqqDXaFclWK/XpIxOqAXQ9gcc/dTljl841CN0KrlyA=";
+      };
+    }
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "teleports";
+  version = "1.20";
+
+  src = fetchFromGitLab {
+    owner = "ubports";
+    repo = "development/apps/teleports";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-hHnQjitBI4RX8DwX1HHicpgAl3pznWN4wC4lkhlh+OI=";
+  };
+
+  patches = [
+    # Remove when https://gitlab.com/ubports/development/apps/teleports/-/merge_requests/551 merged & in release
+    (fetchpatch {
+      name = "0001-teleports-Call-i18n.bindtextdomain.patch";
+      url = "https://gitlab.com/ubports/development/apps/teleports/-/commit/dd537c08453be9bfcdb2ee1eb692514c7e867e41.patch";
+      hash = "sha256-zxxFvoj6jluGPCA9GQsxuYYweaSOVrkD01hZwCtq52U=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'COMMAND git describe --tags --abbrev=0 --exact-match' 'COMMAND echo v${finalAttrs.version}' \
+      --replace-fail 'set(DATA_DIR ''${CMAKE_INSTALL_PREFIX})' 'set(DATA_DIR ''${CMAKE_INSTALL_FULL_DATADIR}/teleports)'
+
+    # Doesn't honour DATA_DIR
+    substituteInPlace app/main.cpp push/pushhelper.cpp libs/qtdlib/client/qtdclient.cpp \
+      --replace-fail 'QGuiApplication::applicationDirPath()' "QString(\"$out/share/teleports\")"
+
+    substituteInPlace teleports.desktop.in \
+      --replace-fail 'assets/icon.svg' 'teleports' \
+      --replace-fail 'assets/splash.svg' 'lomiri-app-launch/splash/teleports.svg'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    intltool
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    content-hub
+    lomiri-indicator-network
+    lomiri-push-qml
+    lomiri-thumbnailer
+    lomiri-ui-toolkit
+    rlottie-qml
+    qqc2-suru-style
+    qtbase
+    qtmultimedia
+    qtpositioning
+    qtquickcontrols2
+    quazip
+    quickflux
+    rlottie
+    tdlib-1811
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/{applications,content-hub/peers,icons/hicolor/scalable/apps,lomiri-app-launch/splash,lomiri-url-dispatcher/urls}
+
+    ln -s $out/share/teleports/teleports.desktop $out/share/applications/teleports.desktop
+    ln -s $out/share/teleports/teleports.content-hub $out/share/content-hub/peers/teleports
+    ln -s $out/share/teleports/assets/icon.svg $out/share/icons/hicolor/scalable/apps/teleports.svg
+    ln -s $out/share/teleports/assets/splash.svg $out/share/lomiri-app-launch/splash/teleports.svg
+    ln -s $out/share/teleports/teleports.url-dispatcher $out/share/lomiri-url-dispatcher/urls/teleports.url-dispatcher
+  '';
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+  };
+
+  meta = {
+    description = "Ubuntu Touch Telegram client";
+    homepage = "https://gitlab.com/ubports/development/apps/teleports";
+    license = with lib.licenses; [
+      mit # main
+      asl20 # benlau/asyncfuture in qtdlib
+      bsd3 # FastScroll.js from Meego? maybe?
+      gpl3Only # components
+      lgpl3Only # components
+    ];
+    mainProgram = "teleports";
+    maintainers = lib.teams.lomiri.members;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index 5cf0fe22caaf..98cfe068086b 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -17,6 +17,7 @@ let
     lomiri-system-settings = callPackage ./applications/lomiri-system-settings/wrapper.nix { };
     lomiri-terminal-app = callPackage ./applications/lomiri-terminal-app { };
     morph-browser = callPackage ./applications/morph-browser { };
+    teleports = callPackage ./applications/teleports { };
 
     #### Data
     lomiri-schemas = callPackage ./data/lomiri-schemas { };
