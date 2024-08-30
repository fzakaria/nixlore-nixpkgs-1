From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] deepin.dde-tray-loader: init at 0.0.5
Date: Fri, 30 Aug 2024 13:13:05 +0000
Message-ID: <338402.patch.7f57fc4424b1@nixpkgs.nixlore.dev>
In-Reply-To: <338402@nixpkgs.nixlore.dev>
References: <338402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338402/commits/7f57fc4424b1c6df1d4b4bff9daa9fa9fcc32faf
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/core/dde-tray-loader/default.nix   | 60 +++++++++++++++++++
 pkgs/desktops/deepin/default.nix              |  1 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/desktops/deepin/core/dde-tray-loader/default.nix

diff --git a/pkgs/desktops/deepin/core/dde-tray-loader/default.nix b/pkgs/desktops/deepin/core/dde-tray-loader/default.nix
new file mode 100644
index 000000000000..d5e7c1779ce6
--- /dev/null
+++ b/pkgs/desktops/deepin/core/dde-tray-loader/default.nix
@@ -0,0 +1,60 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  extra-cmake-modules,
+  pkg-config,
+  dtkwidget,
+  dde-qt-dbus-factory,
+  wayland,
+  wayland-scanner,
+  xorg,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dde-tray-loader";
+  version = "0.0.5";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = "dde-tray-loader";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-ssgDLBzDFDs8FgtMHwa2k+3E3wOc8i0sVvYiYkb7lyE=";
+  };
+
+  postPatch = ''
+    substituteInPlace plugins/dde-dock/CMakeLists.txt \
+      --replace 'add_subdirectory("eye-comfort-mode")' " "
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+    libsForQt5.qttools
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    dtkwidget
+    dde-qt-dbus-factory
+    libsForQt5.qtbase
+    libsForQt5.qtwayland
+    libsForQt5.networkmanager-qt
+    libsForQt5.libdbusmenu
+    wayland
+    xorg.libXcursor
+    xorg.libXtst
+  ];
+
+  meta = {
+    description = "Tray plugins that integrated into task bar";
+    homepage = "https://github.com/linuxdeepin/dde-tray-loader";
+    license = with lib.licenses; [ gpl3Plus ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ rewine ];
+  };
+})
diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index 4280b290a3e6..52f917a9c996 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -62,6 +62,7 @@ let
       dde-widgets = callPackage ./core/dde-widgets { };
       dde-shell = callPackage ./core/dde-shell { };
       dde-grand-search = callPackage ./core/dde-grand-search { };
+      dde-tray-loader = callPackage ./core/dde-tray-loader { };
 
       #### Dtk Application
       deepin-album = callPackage ./apps/deepin-album { };
