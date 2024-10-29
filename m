From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] corectrl: move to by-name
Date: Tue, 29 Oct 2024 17:46:36 +0000
Message-ID: <352151.patch.68ff98fb846d@nixpkgs.nixlore.dev>
In-Reply-To: <352151@nixpkgs.nixlore.dev>
References: <352151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352151/commits/68ff98fb846d4cecce8f388c8ceb70f11731ce21
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/applications/misc/corectrl/default.nix   | 93 -------------------
 .../misc/corectrl/polkit-dir.patch            | 21 -----
 pkgs/by-name/co/corectrl/package.nix          | 84 +++++++++++++++++
 pkgs/by-name/co/corectrl/polkit-dir.patch     | 21 +++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 105 insertions(+), 116 deletions(-)
 delete mode 100644 pkgs/applications/misc/corectrl/default.nix
 delete mode 100644 pkgs/applications/misc/corectrl/polkit-dir.patch
 create mode 100644 pkgs/by-name/co/corectrl/package.nix
 create mode 100644 pkgs/by-name/co/corectrl/polkit-dir.patch

diff --git a/pkgs/applications/misc/corectrl/default.nix b/pkgs/applications/misc/corectrl/default.nix
deleted file mode 100644
index 231360b71902..000000000000
--- a/pkgs/applications/misc/corectrl/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{ lib, stdenv
-, fetchFromGitLab
-, extra-cmake-modules
-, botan3
-, karchive
-, kauth
-, libdrm
-, hwdata
-, mesa-demos
-, polkit
-, procps
-, pugixml
-, spdlog
-, util-linux
-, vulkan-tools
-, qtbase
-, qtcharts
-, qtquickcontrols2
-, qtsvg
-, qttools
-, qtxmlpatterns
-, quazip
-, wrapQtAppsHook
-} :
-
-stdenv.mkDerivation rec{
-  pname = "corectrl";
-  version = "1.4.2";
-
-  src = fetchFromGitLab {
-    owner = "corectrl";
-    repo = "corectrl";
-    rev = "v${version}";
-    hash = "sha256-WOljOakh177om7tLlroFwWO4gYsarfTCeVXX6+dmZs4=";
-  };
-  patches = [
-    ./polkit-dir.patch
-  ];
-
-  nativeBuildInputs = [
-    extra-cmake-modules
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    botan3
-    karchive
-    kauth
-    libdrm
-    mesa-demos
-    polkit
-    procps
-    pugixml
-    spdlog
-    util-linux
-    vulkan-tools
-    qtbase
-    qtcharts
-    qtquickcontrols2
-    qtsvg
-    qttools
-    qtxmlpatterns
-    quazip
-  ];
-
-  cmakeFlags = [
-    "-DWITH_PCI_IDS_PATH=${hwdata}/share/hwdata/pci.ids"
-    "-DINSTALL_DBUS_FILES_IN_PREFIX=true"
-    "-DPOLKIT_POLICY_INSTALL_DIR=${placeholder "out"}/share/polkit-1/actions"
-  ];
-
-  runtimeDeps = [ hwdata mesa-demos vulkan-tools util-linux procps ];
-  binPath = lib.makeBinPath runtimeDeps;
-
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    wrapQtApp $out/bin/corectrl --prefix PATH ":" ${binPath}
-  '';
-
-  meta = with lib; {
-    homepage = "https://gitlab.com/corectrl/corectrl/";
-    description = "Control your computer hardware via application profiles";
-    longDescription = ''
-      CoreCtrl is a Free and Open Source GNU/Linux application that allows you
-      to control with ease your computer hardware using application profiles. It
-      aims to be flexible, comfortable and accessible to regular users.
-    '';
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ Scrumplex ];
-  };
-}
-# TODO: report upstream that libdrm is not detected at configure time
diff --git a/pkgs/applications/misc/corectrl/polkit-dir.patch b/pkgs/applications/misc/corectrl/polkit-dir.patch
deleted file mode 100644
index beaef3b5097e..000000000000
--- a/pkgs/applications/misc/corectrl/polkit-dir.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/src/helper/CMakeLists.txt b/src/helper/CMakeLists.txt
-index 3fe2ace..2542ea1 100644
---- a/src/helper/CMakeLists.txt
-+++ b/src/helper/CMakeLists.txt
-@@ -22,15 +22,7 @@ message("D-Bus files will be installed into ${DBUS_DATADIR_PREFIX_DIR}/dbus-1")
- 
- # Find polkit
- pkg_check_modules(POLKIT REQUIRED polkit-gobject-1)
--execute_process(
--  COMMAND pkg-config --variable=policydir polkit-gobject-1
--  RESULT_VARIABLE POLKIT_POLICY_INSTALL_DIR_RESULT
--  OUTPUT_VARIABLE POLKIT_POLICY_INSTALL_DIR
--  OUTPUT_STRIP_TRAILING_WHITESPACE
--)
--if(NOT POLKIT_POLICY_INSTALL_DIR_RESULT EQUAL "0")
--  message(FATAL_ERROR "Failed to retrieve Polkit `policydir` variable using pkg-config")
--endif()
-+option(POLKIT_POLICY_INSTALL_DIR "Polkit policy directory")
- 
- list(APPEND HELPER_COMPILE_DEFINITIONS
-   ELPP_THREAD_SAFE
diff --git a/pkgs/by-name/co/corectrl/package.nix b/pkgs/by-name/co/corectrl/package.nix
new file mode 100644
index 000000000000..83a645330da5
--- /dev/null
+++ b/pkgs/by-name/co/corectrl/package.nix
@@ -0,0 +1,84 @@
+{ lib, stdenv
+, fetchFromGitLab
+, extra-cmake-modules
+, botan3
+, libdrm
+, hwdata
+, mesa-demos
+, polkit
+, procps
+, pugixml
+, spdlog
+, util-linux
+, vulkan-tools
+, libsForQt5
+} :
+
+stdenv.mkDerivation rec{
+  pname = "corectrl";
+  version = "1.4.2";
+
+  src = fetchFromGitLab {
+    owner = "corectrl";
+    repo = "corectrl";
+    rev = "v${version}";
+    hash = "sha256-WOljOakh177om7tLlroFwWO4gYsarfTCeVXX6+dmZs4=";
+  };
+  patches = [
+    ./polkit-dir.patch
+  ];
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    botan3
+    libsForQt5.karchive
+    libsForQt5.kauth
+    libdrm
+    mesa-demos
+    polkit
+    procps
+    pugixml
+    spdlog
+    util-linux
+    vulkan-tools
+    libsForQt5.qtbase
+    libsForQt5.qtcharts
+    libsForQt5.qtquickcontrols2
+    libsForQt5.qtsvg
+    libsForQt5.qttools
+    libsForQt5.qtxmlpatterns
+    libsForQt5.quazip
+  ];
+
+  cmakeFlags = [
+    "-DWITH_PCI_IDS_PATH=${hwdata}/share/hwdata/pci.ids"
+    "-DINSTALL_DBUS_FILES_IN_PREFIX=true"
+    "-DPOLKIT_POLICY_INSTALL_DIR=${placeholder "out"}/share/polkit-1/actions"
+  ];
+
+  runtimeDeps = [ hwdata mesa-demos vulkan-tools util-linux procps ];
+  binPath = lib.makeBinPath runtimeDeps;
+
+  dontWrapQtApps = true;
+
+  postInstall = ''
+    wrapQtApp $out/bin/corectrl --prefix PATH ":" ${binPath}
+  '';
+
+  meta = with lib; {
+    homepage = "https://gitlab.com/corectrl/corectrl/";
+    description = "Control your computer hardware via application profiles";
+    longDescription = ''
+      CoreCtrl is a Free and Open Source GNU/Linux application that allows you
+      to control with ease your computer hardware using application profiles. It
+      aims to be flexible, comfortable and accessible to regular users.
+    '';
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ Scrumplex ];
+  };
+}
+# TODO: report upstream that libdrm is not detected at configure time
diff --git a/pkgs/by-name/co/corectrl/polkit-dir.patch b/pkgs/by-name/co/corectrl/polkit-dir.patch
new file mode 100644
index 000000000000..beaef3b5097e
--- /dev/null
+++ b/pkgs/by-name/co/corectrl/polkit-dir.patch
@@ -0,0 +1,21 @@
+diff --git a/src/helper/CMakeLists.txt b/src/helper/CMakeLists.txt
+index 3fe2ace..2542ea1 100644
+--- a/src/helper/CMakeLists.txt
++++ b/src/helper/CMakeLists.txt
+@@ -22,15 +22,7 @@ message("D-Bus files will be installed into ${DBUS_DATADIR_PREFIX_DIR}/dbus-1")
+ 
+ # Find polkit
+ pkg_check_modules(POLKIT REQUIRED polkit-gobject-1)
+-execute_process(
+-  COMMAND pkg-config --variable=policydir polkit-gobject-1
+-  RESULT_VARIABLE POLKIT_POLICY_INSTALL_DIR_RESULT
+-  OUTPUT_VARIABLE POLKIT_POLICY_INSTALL_DIR
+-  OUTPUT_STRIP_TRAILING_WHITESPACE
+-)
+-if(NOT POLKIT_POLICY_INSTALL_DIR_RESULT EQUAL "0")
+-  message(FATAL_ERROR "Failed to retrieve Polkit `policydir` variable using pkg-config")
+-endif()
++option(POLKIT_POLICY_INSTALL_DIR "Polkit policy directory")
+ 
+ list(APPEND HELPER_COMPILE_DEFINITIONS
+   ELPP_THREAD_SAFE
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 766fadbf0619..57ea8fb762a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28416,8 +28416,6 @@ with pkgs;
 
   copyq = qt6Packages.callPackage ../applications/misc/copyq { };
 
-  corectrl = libsForQt5.callPackage ../applications/misc/corectrl { };
-
   coreth = callPackage ../applications/networking/coreth { };
 
   cpeditor = libsForQt5.callPackage ../applications/editors/cpeditor { };
