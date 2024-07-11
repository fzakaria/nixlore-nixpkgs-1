From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-client: drop
Date: Thu, 11 Jul 2024 16:39:55 +0000
Message-ID: <326344.patch.da2844560494@nixpkgs.nixlore.dev>
In-Reply-To: <326344@nixpkgs.nixlore.dev>
References: <326344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326344/commits/da2844560494afa82998e50ef1e6307e002025bb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream regularly re-tags their releases and is unwilling to stop doing
so. See https://github.com/nextcloud/desktop/issues/6903.
---
 nixos/modules/services/web-apps/nextcloud.md  |   3 +-
 ...y-copy-dbus-files-into-the-store-dir.patch |  21 ----
 ...e-autostart-entry-do-not-use-an-abso.patch |  24 ----
 .../networking/nextcloud-client/default.nix   | 103 ------------------
 pkgs/top-level/all-packages.nix               |   3 -
 5 files changed, 1 insertion(+), 153 deletions(-)
 delete mode 100644 pkgs/applications/networking/nextcloud-client/0001-Explicitly-copy-dbus-files-into-the-store-dir.patch
 delete mode 100644 pkgs/applications/networking/nextcloud-client/0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
 delete mode 100644 pkgs/applications/networking/nextcloud-client/default.nix

diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
index c433be5350b5..be50fb7aefc7 100644
--- a/nixos/modules/services/web-apps/nextcloud.md
+++ b/nixos/modules/services/web-apps/nextcloud.md
@@ -2,8 +2,7 @@
 
 [Nextcloud](https://nextcloud.com/) is an open-source,
 self-hostable cloud platform. The server setup can be automated using
-[services.nextcloud](#opt-services.nextcloud.enable). A
-desktop client is packaged at `pkgs.nextcloud-client`.
+[services.nextcloud](#opt-services.nextcloud.enable).
 
 The current default by NixOS is `nextcloud29` which is also the latest
 major version available.
diff --git a/pkgs/applications/networking/nextcloud-client/0001-Explicitly-copy-dbus-files-into-the-store-dir.patch b/pkgs/applications/networking/nextcloud-client/0001-Explicitly-copy-dbus-files-into-the-store-dir.patch
deleted file mode 100644
index 56cc005733a7..000000000000
--- a/pkgs/applications/networking/nextcloud-client/0001-Explicitly-copy-dbus-files-into-the-store-dir.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-From bbd366348d1f0e334d4604d04e293a046070e666 Mon Sep 17 00:00:00 2001
-From: Maximilian Bosch <maximilian@mbosch.me>
-Date: Fri, 23 Aug 2019 00:19:20 +0200
-Subject: [PATCH] Explicitly copy dbus files into the store dir
-
----
- shell_integration/libcloudproviders/CMakeLists.txt | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/shell_integration/libcloudproviders/CMakeLists.txt b/shell_integration/libcloudproviders/CMakeLists.txt
-index b4434d0..b57e033 100644
---- a/shell_integration/libcloudproviders/CMakeLists.txt
-+++ b/shell_integration/libcloudproviders/CMakeLists.txt
-@@ -4,6 +4,7 @@ if(${CMAKE_VERSION} VERSION_GREATER_EQUAL "3.28.0")
- else()
-     pkg_get_variable(_install_dir dbus-1 session_bus_services_dir)
- endif()
-+    set(_install_dir "${CMAKE_INSTALL_DATADIR}/dbus-1/service")
-     foreach (_i ${_sources})
-         get_filename_component(_service_file ${_i} ABSOLUTE)
-         string(REGEX REPLACE "\\.service.*$" ".service" _output_file ${_i})
diff --git a/pkgs/applications/networking/nextcloud-client/0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch b/pkgs/applications/networking/nextcloud-client/0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
deleted file mode 100644
index d3bac6af08d2..000000000000
--- a/pkgs/applications/networking/nextcloud-client/0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From 54255deceaaaf118e9daadc3dd9f517c33bdd658 Mon Sep 17 00:00:00 2001
-From: Ilan Joselevich <personal@ilanjoselevich.com>
-Date: Tue, 30 Nov 2021 22:50:43 +0200
-Subject: [PATCH] When creating the autostart entry, do not use an absolute
-
----
- src/common/utility_unix.cpp | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/src/common/utility_unix.cpp b/src/common/utility_unix.cpp
-index 887213f09..c66468306 100644
---- a/src/common/utility_unix.cpp
-+++ b/src/common/utility_unix.cpp
-@@ -88,7 +88,7 @@ void setLaunchOnStartup_private(const QString &appName, const QString &guiName,
-         ts << QLatin1String("[Desktop Entry]\n")
-            << QLatin1String("Name=") << guiName << QLatin1Char('\n')
-            << QLatin1String("GenericName=") << QLatin1String("File Synchronizer\n")
--           << QLatin1String("Exec=\"") << executablePath << "\" --background\n"
-+           << QLatin1String("Exec=") << "nextcloud --background" << endl
-            << QLatin1String("Terminal=") << "false\n"
-            << QLatin1String("Icon=") << APPLICATION_ICON_NAME << QLatin1Char('\n')
-            << QLatin1String("Categories=") << QLatin1String("Network\n")
--- 
-2.33.1
diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
deleted file mode 100644
index 88e53389598a..000000000000
--- a/pkgs/applications/networking/nextcloud-client/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, extra-cmake-modules
-, inotify-tools
-, libcloudproviders
-, librsvg
-, libsecret
-, openssl
-, pcre
-, pkg-config
-, qtbase
-, qtkeychain
-, qttools
-, qtwebengine
-, qtwebsockets
-, qtquickcontrols2
-, qtgraphicaleffects
-, plasma5Packages
-, sphinx
-, sqlite
-, xdg-utils
-, wrapQtAppsHook
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nextcloud-client";
-  version = "3.13.2";
-
-  outputs = [ "out" "dev" ];
-
-  src = fetchFromGitHub {
-    owner = "nextcloud";
-    repo = "desktop";
-    rev = "v${version}";
-    hash = "sha256-hZjmAdh9QQ2bAIYL3K7scl59kz9Wxnv9f6rKMeuKb7U=";
-  };
-
-  patches = [
-    # Explicitly move dbus configuration files to the store path rather than `/etc/dbus-1/services`.
-    ./0001-Explicitly-copy-dbus-files-into-the-store-dir.patch
-    ./0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
-  ];
-
-  postPatch = ''
-    for file in src/libsync/vfs/*/CMakeLists.txt; do
-      substituteInPlace $file \
-        --replace "PLUGINDIR" "KDE_INSTALL_PLUGINDIR"
-    done
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    extra-cmake-modules
-    librsvg
-    sphinx
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    inotify-tools
-    libcloudproviders
-    libsecret
-    openssl
-    pcre
-    plasma5Packages.kio
-    qtbase
-    qtkeychain
-    qttools
-    qtwebengine
-    qtquickcontrols2
-    qtgraphicaleffects
-    qtwebsockets
-    sqlite
-  ];
-
-  qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret ]}"
-    # make xdg-open overrideable at runtime
-    "--suffix PATH : ${lib.makeBinPath [ xdg-utils ]}"
-  ];
-
-  cmakeFlags = [
-    "-DBUILD_UPDATER=off"
-    "-DCMAKE_INSTALL_LIBDIR=lib" # expected to be prefix-relative by build code setting RPATH
-    "-DMIRALL_VERSION_SUFFIX=" # remove git suffix from version
-  ];
-
-  postBuild = ''
-    make doc-man
-  '';
-
-  meta = with lib; {
-    description = "Nextcloud themed desktop client";
-    homepage = "https://nextcloud.com";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ kranzes SuperSandro2000 ];
-    platforms = platforms.linux;
-    mainProgram = "nextcloud";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 722792b76cc6..4b37f9be8b05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10794,9 +10794,6 @@ with pkgs;
     apps = lib.importJSON ../servers/nextcloud/packages/29.json;
   };
 
-
-  nextcloud-client = libsForQt5.callPackage ../applications/networking/nextcloud-client { };
-
   nextcloud-news-updater = callPackage ../servers/nextcloud/news-updater.nix { };
 
   nextcloud-notify_push = callPackage ../servers/nextcloud/notify_push.nix { };
