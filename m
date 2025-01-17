From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] deepin.deepin-voice-note: remove
Date: Fri, 17 Jan 2025 01:55:38 +0000
Message-ID: <374427.patch.6ddb842a691f@nixpkgs.nixlore.dev>
In-Reply-To: <374427@nixpkgs.nixlore.dev>
References: <374427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374427/commits/6ddb842a691f7217d7e9abfeb65a3b4f963c1801
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/apps/deepin-voice-note/default.nix | 89 -------------------
 .../use_v23_dbus_interface.diff               | 13 ---
 pkgs/desktops/deepin/default.nix              |  2 +-
 3 files changed, 1 insertion(+), 103 deletions(-)
 delete mode 100644 pkgs/desktops/deepin/apps/deepin-voice-note/default.nix
 delete mode 100644 pkgs/desktops/deepin/apps/deepin-voice-note/use_v23_dbus_interface.diff

diff --git a/pkgs/desktops/deepin/apps/deepin-voice-note/default.nix b/pkgs/desktops/deepin/apps/deepin-voice-note/default.nix
deleted file mode 100644
index 46a35db365c2..000000000000
--- a/pkgs/desktops/deepin/apps/deepin-voice-note/default.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  libsForQt5,
-  dtkwidget,
-  qt5integration,
-  qt5platform-plugins,
-  dde-qt-dbus-factory,
-  deepin-movie-reborn,
-  libvlc,
-  gst_all_1,
-  gtest,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "deepin-voice-note";
-  version = "6.0.18";
-
-  src = fetchFromGitHub {
-    owner = "linuxdeepin";
-    repo = pname;
-    rev = version;
-    hash = "sha256-GbSYXwJoNfbg+31454GjMbXRqrtk2bSZJCk18ILfAn4=";
-  };
-
-  patches = [ ./use_v23_dbus_interface.diff ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace "/usr" "$out"
-    substituteInPlace src/common/audiowatcher.cpp \
-      --replace "/usr/share" "$out/share"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    libsForQt5.qttools
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  buildInputs =
-    [
-      libsForQt5.qtbase
-      libsForQt5.qtsvg
-      dtkwidget
-      qt5integration
-      qt5platform-plugins
-      dde-qt-dbus-factory
-      deepin-movie-reborn
-      libsForQt5.qtmultimedia
-      libsForQt5.qtwebengine
-      libvlc
-      gtest
-    ]
-    ++ (with gst_all_1; [
-      gstreamer
-      gst-plugins-base
-    ]);
-
-  strictDeps = true;
-
-  cmakeFlags = [ "-DVERSION=${version}" ];
-
-  qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [
-        gst_all_1.gstreamer
-        gst_all_1.gst-plugins-base
-      ]
-    }"
-  ];
-
-  preFixup = ''
-    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
-  '';
-
-  meta = {
-    description = "Simple memo software with texts and voice recordings";
-    mainProgram = "deepin-voice-note";
-    homepage = "https://github.com/linuxdeepin/deepin-voice-note";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = lib.teams.deepin.members;
-  };
-}
diff --git a/pkgs/desktops/deepin/apps/deepin-voice-note/use_v23_dbus_interface.diff b/pkgs/desktops/deepin/apps/deepin-voice-note/use_v23_dbus_interface.diff
deleted file mode 100644
index 213b73e36b41..000000000000
--- a/pkgs/desktops/deepin/apps/deepin-voice-note/use_v23_dbus_interface.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index e7bfb81..f56f11a 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -103,7 +103,7 @@ set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS}  -fstack-protector-all")
- execute_process(COMMAND cat /etc/os-version OUTPUT_VARIABLE OS_INFO_STR)
- string(REGEX MATCHALL "MajorVersion=[0-9]+" MAJOR_STR "${OS_INFO_STR}")
- string(REGEX MATCH "[0-9]+" MAJOR_VERSION "${MAJOR_STR}")
--if (MAJOR_VERSION MATCHES "23")
-+if (TRUE)
-     message("--------------------- OS_BUILD_V23 on")
-     add_definitions(-DOS_BUILD_V23)
- endif()
diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index 9b442f50d282..1719ed127fc1 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -79,7 +79,6 @@ let
       deepin-system-monitor = callPackage ./apps/deepin-system-monitor { };
       deepin-terminal = callPackage ./apps/deepin-terminal { };
       deepin-reader = callPackage ./apps/deepin-reader { };
-      deepin-voice-note = callPackage ./apps/deepin-voice-note { };
       deepin-screensaver = callPackage ./apps/deepin-screensaver { };
 
       #### Go Packages
@@ -116,6 +115,7 @@ let
       go-dbus-factory = throw "Then 'deepin.go-dbus-factory' package was removed, use 'go mod' to manage it"; # added 2024-05-31
       deepin-movie-reborn = throw "'deepin.deepin-movie-reborn' has been removed as it was broken and unmaintained in nixpkgs, Please use 'vlc' instead"; # added 2025-01-16;
       deepin-album = throw "'deepin.deepin-album' has been removed as it was broken and unmaintained in nixpkgs, Please use 'kdePackages.gwenview' instead"; # added 2025-01-16
+      deepin-voice-note = throw "'deepin.deepin-voice-note' has been removed as it depending on deepin-movie-reborn which was broken"; # added 2025-01-16
     };
 in
 lib.makeScope pkgs.newScope packages
