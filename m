From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] deepin.deepin-camera: remove
Date: Fri, 17 Jan 2025 01:55:41 +0000
Message-ID: <374427.patch.e5b1713132c7@nixpkgs.nixlore.dev>
In-Reply-To: <374427@nixpkgs.nixlore.dev>
References: <374427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374427/commits/e5b1713132c7d6dc6e0d9be3f2d9257967e57667
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/apps/deepin-camera/default.nix     | 111 ------------------
 .../apps/deepin-camera/dont_use_libPath.diff  |  24 ----
 pkgs/desktops/deepin/default.nix              |   2 +-
 3 files changed, 1 insertion(+), 136 deletions(-)
 delete mode 100644 pkgs/desktops/deepin/apps/deepin-camera/default.nix
 delete mode 100644 pkgs/desktops/deepin/apps/deepin-camera/dont_use_libPath.diff

diff --git a/pkgs/desktops/deepin/apps/deepin-camera/default.nix b/pkgs/desktops/deepin/apps/deepin-camera/default.nix
deleted file mode 100644
index 750696aee61a..000000000000
--- a/pkgs/desktops/deepin/apps/deepin-camera/default.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  libsForQt5,
-  dtkwidget,
-  wayland,
-  dwayland,
-  qt5integration,
-  qt5platform-plugins,
-  image-editor,
-  ffmpeg_6,
-  ffmpegthumbnailer,
-  libusb1,
-  libpciaccess,
-  portaudio,
-  libv4l,
-  gst_all_1,
-  systemd,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "deepin-camera";
-  version = "6.0.5";
-
-  src = fetchFromGitHub {
-    owner = "linuxdeepin";
-    repo = pname;
-    rev = version;
-    hash = "sha256-3q8yV8GpCPKW780YpCn+xLeFBGJFoAMmKSFCAH9OXoE=";
-  };
-
-  # QLibrary and dlopen work with LD_LIBRARY_PATH
-  patches = [ ./dont_use_libPath.diff ];
-
-  postPatch = ''
-    substituteInPlace src/CMakeLists.txt \
-      --replace "/usr/share/libimagevisualresult" "${image-editor}/share/libimagevisualresult" \
-      --replace "/usr/include/libusb-1.0" "${lib.getDev libusb1}/include/libusb-1.0"
-    substituteInPlace src/com.deepin.Camera.service \
-      --replace "/usr/bin/qdbus" "${lib.getBin libsForQt5.qttools}/bin/qdbus" \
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
-      dtkwidget
-      wayland
-      dwayland
-      qt5integration
-      qt5platform-plugins
-      image-editor
-      libsForQt5.qtbase
-      libsForQt5.qtmultimedia
-      ffmpeg_6
-      ffmpegthumbnailer
-      libusb1
-      libpciaccess
-      portaudio
-      libv4l
-    ]
-    ++ (with gst_all_1; [
-      gstreamer
-      gst-plugins-base
-    ]);
-
-  cmakeFlags = [ "-DVERSION=${version}" ];
-
-  strictDeps = true;
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-I${gst_all_1.gstreamer.dev}/include/gstreamer-1.0"
-    "-I${gst_all_1.gst-plugins-base.dev}/include/gstreamer-1.0"
-  ];
-
-  qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${
-      lib.makeLibraryPath [
-        ffmpeg_6
-        ffmpegthumbnailer
-        gst_all_1.gstreamer
-        gst_all_1.gst-plugins-base
-        libusb1
-        libv4l
-        portaudio
-        systemd
-      ]
-    }"
-  ];
-
-  preFixup = ''
-    qtWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
-  '';
-
-  meta = {
-    description = "Tool to view camera, take photo and video";
-    homepage = "https://github.com/linuxdeepin/deepin-camera";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = lib.teams.deepin.members;
-  };
-}
diff --git a/pkgs/desktops/deepin/apps/deepin-camera/dont_use_libPath.diff b/pkgs/desktops/deepin/apps/deepin-camera/dont_use_libPath.diff
deleted file mode 100644
index f8e005f577a3..000000000000
--- a/pkgs/desktops/deepin/apps/deepin-camera/dont_use_libPath.diff
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/src/src/gstvideowriter.cpp b/src/src/gstvideowriter.cpp
-index c96c8b0..fcc11da 100644
---- a/src/src/gstvideowriter.cpp
-+++ b/src/src/gstvideowriter.cpp
-@@ -282,6 +282,7 @@ void GstVideoWriter::loadAppSrcCaps()
- 
- QString GstVideoWriter::libPath(const QString &strlib)
- {
-+    return strlib;
-     QDir  dir;
-     QString path  = QLibraryInfo::location(QLibraryInfo::LibrariesPath);
-     dir.setPath(path);
-diff --git a/src/src/mainwindow.cpp b/src/src/mainwindow.cpp
-index d3c6c24..6d313a6 100644
---- a/src/src/mainwindow.cpp
-+++ b/src/src/mainwindow.cpp
-@@ -784,6 +784,7 @@ void CMainWindow::slotPopupSettingsDialog()
- 
- QString CMainWindow::libPath(const QString &strlib)
- {
-+    return strlib;
-     QDir  dir;
-     QString path  = QLibraryInfo::location(QLibraryInfo::LibrariesPath);
-     dir.setPath(path);
diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index 1b25f3d2d7bc..b80a0353b20b 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -66,7 +66,6 @@ let
 
       #### Dtk Application
       deepin-calculator = callPackage ./apps/deepin-calculator { };
-      deepin-camera = callPackage ./apps/deepin-camera { };
       deepin-compressor = callPackage ./apps/deepin-compressor { };
       deepin-draw = callPackage ./apps/deepin-draw { };
       deepin-editor = callPackage ./apps/deepin-editor { };
@@ -116,6 +115,7 @@ let
       deepin-voice-note = throw "'deepin.deepin-voice-note' has been removed as it depending on deepin-movie-reborn which was broken"; # added 2025-01-16
       deepin-screen-recorder = throw "'deepin.deepin-screen-recorder' has been removed as it was broken and unmaintained in nixpkgs, Please use 'flameshot' or 'simplescreenrecorder' instead"; # added 2025-01-16
       deepin-ocr-plugin-manager = throw "'deepin.deepin-ocr-plugin-manager' has been removed as it was outdated"; # added 2025-01-16
+      deepin-camera = throw "'deepin.deepin-camera' has been removed as it was unmaintained in nixpkgs, Please use 'snapshot' instead"; # added 2025-01-16
     };
 in
 lib.makeScope pkgs.newScope packages
