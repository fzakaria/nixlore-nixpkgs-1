From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nextcloud-client: move to by-name, tweak
Date: Sat, 28 Dec 2024 20:09:27 +0000
Message-ID: <368914.patch.a213da1d8bba@nixpkgs.nixlore.dev>
In-Reply-To: <368914@nixpkgs.nixlore.dev>
References: <368914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368914/commits/a213da1d8bba75dc5b0c0677704c06d16acf1e79
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 ...e-autostart-entry-do-not-use-an-abso.patch |  24 ----
 .../networking/nextcloud-client/default.nix   | 104 ------------------
 ...e-autostart-entry-do-not-use-an-abso.patch |  24 ++++
 pkgs/by-name/ne/nextcloud-client/package.nix  |  98 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 122 insertions(+), 130 deletions(-)
 delete mode 100644 pkgs/applications/networking/nextcloud-client/0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
 delete mode 100644 pkgs/applications/networking/nextcloud-client/default.nix
 create mode 100644 pkgs/by-name/ne/nextcloud-client/0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
 create mode 100644 pkgs/by-name/ne/nextcloud-client/package.nix

diff --git a/pkgs/applications/networking/nextcloud-client/0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch b/pkgs/applications/networking/nextcloud-client/0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
deleted file mode 100644
index 312a0d089f60..000000000000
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
-+           << QLatin1String("Exec=") << "nextcloud --background\n"
-            << QLatin1String("Terminal=") << "false\n"
-            << QLatin1String("Icon=") << APPLICATION_ICON_NAME << QLatin1Char('\n')
-            << QLatin1String("Categories=") << QLatin1String("Network\n")
--- 
-2.33.1
diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
deleted file mode 100644
index 376dbae74836..000000000000
--- a/pkgs/applications/networking/nextcloud-client/default.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, extra-cmake-modules
-, inotify-tools
-, kdePackages
-, libcloudproviders
-, librsvg
-, libsecret
-, openssl
-, pcre
-, pkg-config
-, qt5compat
-, qtbase
-, qtkeychain
-, qtsvg
-, qttools
-, qtwebengine
-, qtwebsockets
-, sphinx
-, sqlite
-, xdg-utils
-, qtwayland
-, wrapQtAppsHook
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nextcloud-client";
-  version = "3.14.3";
-
-  outputs = [ "out" "dev" ];
-
-  src = fetchFromGitHub {
-    owner = "nextcloud-releases";
-    repo = "desktop";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-nYoBs5EnWiqYRsqc5CPxCIs0NAxSprI9PV0lO/c8khw=";
-  };
-
-  patches = [
-    ./0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
-  ];
-
-  postPatch = ''
-    for file in src/libsync/vfs/*/CMakeLists.txt; do
-      substituteInPlace $file \
-        --replace-fail "PLUGINDIR" "KDE_INSTALL_PLUGINDIR"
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
-    kdePackages.kio
-    libcloudproviders
-    libsecret
-    openssl
-    pcre
-    qt5compat
-    qtbase
-    qtkeychain
-    qtsvg
-    qttools
-    qtwebengine
-    qtwebsockets
-    sqlite
-    qtwayland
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
-    changelog = "https://github.com/nextcloud/desktop/releases/tag/v${version}";
-    description = "Desktop sync client for Nextcloud";
-    homepage = "https://nextcloud.com";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ kranzes SuperSandro2000 ];
-    platforms = platforms.linux;
-    mainProgram = "nextcloud";
-  };
-}
diff --git a/pkgs/by-name/ne/nextcloud-client/0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch b/pkgs/by-name/ne/nextcloud-client/0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
new file mode 100644
index 000000000000..312a0d089f60
--- /dev/null
+++ b/pkgs/by-name/ne/nextcloud-client/0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
@@ -0,0 +1,24 @@
+From 54255deceaaaf118e9daadc3dd9f517c33bdd658 Mon Sep 17 00:00:00 2001
+From: Ilan Joselevich <personal@ilanjoselevich.com>
+Date: Tue, 30 Nov 2021 22:50:43 +0200
+Subject: [PATCH] When creating the autostart entry, do not use an absolute
+
+---
+ src/common/utility_unix.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/common/utility_unix.cpp b/src/common/utility_unix.cpp
+index 887213f09..c66468306 100644
+--- a/src/common/utility_unix.cpp
++++ b/src/common/utility_unix.cpp
+@@ -88,7 +88,7 @@ void setLaunchOnStartup_private(const QString &appName, const QString &guiName,
+         ts << QLatin1String("[Desktop Entry]\n")
+            << QLatin1String("Name=") << guiName << QLatin1Char('\n')
+            << QLatin1String("GenericName=") << QLatin1String("File Synchronizer\n")
+-           << QLatin1String("Exec=\"") << executablePath << "\" --background\n"
++           << QLatin1String("Exec=") << "nextcloud --background\n"
+            << QLatin1String("Terminal=") << "false\n"
+            << QLatin1String("Icon=") << APPLICATION_ICON_NAME << QLatin1Char('\n')
+            << QLatin1String("Categories=") << QLatin1String("Network\n")
+-- 
+2.33.1
diff --git a/pkgs/by-name/ne/nextcloud-client/package.nix b/pkgs/by-name/ne/nextcloud-client/package.nix
new file mode 100644
index 000000000000..18a63ad2e8ad
--- /dev/null
+++ b/pkgs/by-name/ne/nextcloud-client/package.nix
@@ -0,0 +1,98 @@
+{ lib
+, gitUpdater
+, fetchFromGitHub
+, qt6Packages
+, cmake
+, extra-cmake-modules
+, inotify-tools
+, kdePackages
+, libcloudproviders
+, librsvg
+, libsecret
+, openssl
+, pcre
+, pkg-config
+, sphinx
+, sqlite
+, xdg-utils
+}:
+
+qt6Packages.stdenv.mkDerivation rec {
+  pname = "nextcloud-client";
+  version = "3.14.3";
+
+  outputs = [ "out" "dev" ];
+
+  src = fetchFromGitHub {
+    owner = "nextcloud-releases";
+    repo = "desktop";
+    tag = "v${version}";
+    hash = "sha256-nYoBs5EnWiqYRsqc5CPxCIs0NAxSprI9PV0lO/c8khw=";
+  };
+
+  patches = [
+    ./0001-When-creating-the-autostart-entry-do-not-use-an-abso.patch
+  ];
+
+  postPatch = ''
+    for file in src/libsync/vfs/*/CMakeLists.txt; do
+      substituteInPlace $file \
+        --replace-fail "PLUGINDIR" "KDE_INSTALL_PLUGINDIR"
+    done
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    extra-cmake-modules
+    librsvg
+    sphinx
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    inotify-tools
+    kdePackages.kio
+    libcloudproviders
+    libsecret
+    openssl
+    pcre
+    qt6Packages.qt5compat
+    qt6Packages.qtbase
+    qt6Packages.qtkeychain
+    qt6Packages.qtsvg
+    qt6Packages.qttools
+    qt6Packages.qtwebengine
+    qt6Packages.qtwebsockets
+    qt6Packages.qtwayland
+    sqlite
+  ];
+
+  qtWrapperArgs = [
+    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret ]}"
+    # make xdg-open overrideable at runtime
+    "--suffix PATH : ${lib.makeBinPath [ xdg-utils ]}"
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_UPDATER=off"
+    "-DCMAKE_INSTALL_LIBDIR=lib" # expected to be prefix-relative by build code setting RPATH
+    "-DMIRALL_VERSION_SUFFIX=" # remove git suffix from version
+  ];
+
+  postBuild = ''
+    make doc-man
+  '';
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    changelog = "https://github.com/nextcloud/desktop/releases/tag/v${version}";
+    description = "Desktop sync client for Nextcloud";
+    homepage = "https://nextcloud.com";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ kranzes SuperSandro2000 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "nextcloud";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86ce4f1eb9a2..7baad67708f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4445,8 +4445,6 @@ with pkgs;
   nextcloud29Packages = callPackage ../servers/nextcloud/packages { ncVersion = "29"; };
   nextcloud30Packages = callPackage ../servers/nextcloud/packages { ncVersion = "30"; };
 
-  nextcloud-client = qt6Packages.callPackage ../applications/networking/nextcloud-client { };
-
   nextcloud-news-updater = callPackage ../servers/nextcloud/news-updater.nix { };
 
   nextcloud-notify_push = callPackage ../servers/nextcloud/notify_push.nix { };
