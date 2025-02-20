From: "polygon" <polygon@wh2.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serial-studio: 1.1.7 -> 3.0.6 + fixes
Date: Thu, 20 Feb 2025 22:13:38 +0000
Message-ID: <383768.patch.e75791d411f7@nixpkgs.nixlore.dev>
In-Reply-To: <383768@nixpkgs.nixlore.dev>
References: <383768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383768/commits/e75791d411f71ed0f5e5f2779f70583cbc00ca0d
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/serial-studio/default.nix            | 43 ---------------
 .../serial-studio/0001-CMake-Deploy-Fix.patch | 45 ++++++++++++++++
 .../0002-Connect-Button-Fix.patch             | 16 ++++++
 pkgs/by-name/se/serial-studio/package.nix     | 53 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 114 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/misc/serial-studio/default.nix
 create mode 100644 pkgs/by-name/se/serial-studio/0001-CMake-Deploy-Fix.patch
 create mode 100644 pkgs/by-name/se/serial-studio/0002-Connect-Button-Fix.patch
 create mode 100644 pkgs/by-name/se/serial-studio/package.nix

diff --git a/pkgs/applications/misc/serial-studio/default.nix b/pkgs/applications/misc/serial-studio/default.nix
deleted file mode 100644
index 081cff81337b..000000000000
--- a/pkgs/applications/misc/serial-studio/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qmake,
-  qtquickcontrols2,
-  qtserialport,
-  qtsvg,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "serial-studio";
-  version = "1.1.7";
-
-  src = fetchFromGitHub {
-    owner = "Serial-Studio";
-    repo = "Serial-Studio";
-    rev = "v${version}";
-    hash = "sha256-Tsd1PGB7cO8h3HDifOtB8jsnj+fS4a/o5nfLoohVLM4=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtquickcontrols2
-    qtserialport
-    qtsvg
-  ];
-
-  meta = with lib; {
-    description = "Multi-purpose serial data visualization & processing program";
-    mainProgram = "serial-studio";
-    homepage = "https://serial-studio.github.io/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/se/serial-studio/0001-CMake-Deploy-Fix.patch b/pkgs/by-name/se/serial-studio/0001-CMake-Deploy-Fix.patch
new file mode 100644
index 000000000000..705039b635bc
--- /dev/null
+++ b/pkgs/by-name/se/serial-studio/0001-CMake-Deploy-Fix.patch
@@ -0,0 +1,45 @@
+diff --git a/app/CMakeLists.txt b/app/CMakeLists.txt
+index e69150cd..c4ce7975 100644
+--- a/app/CMakeLists.txt
++++ b/app/CMakeLists.txt
+@@ -257,16 +257,16 @@ elseif(APPLE)
+   MACOSX_BUNDLE_INFO_PLIST ${INFO_MACOSX}
+  )
+ elseif(UNIX)
+- install(TARGETS ${PROJECT_EXECUTABLE} RUNTIME DESTINATION /usr/bin)
++ install(TARGETS ${PROJECT_EXECUTABLE} RUNTIME DESTINATION bin)
+ 
+  install(
+   FILES ${CMAKE_CURRENT_SOURCE_DIR}/deploy/linux/serial-studio.png
+-  DESTINATION /usr/share/pixmaps
++  DESTINATION share/pixmaps
+  )
+ 
+ install(
+  FILES ${CMAKE_CURRENT_SOURCE_DIR}/deploy/linux/serial-studio.desktop
+- DESTINATION /usr/share/applications
++ DESTINATION share/applications
+ )
+ endif()
+ 
+@@ -289,17 +289,6 @@ elseif(WIN32)
+  set(deploy_tool_options_arg --no-compiler-runtime -force-openssl --release)
+ endif()
+ 
+-qt_generate_deploy_qml_app_script(
+- TARGET ${PROJECT_EXECUTABLE}
+- OUTPUT_SCRIPT deploy_script
+- MACOS_BUNDLE_POST_BUILD
+- NO_UNSUPPORTED_PLATFORM_ERROR
+- DEPLOY_USER_QML_MODULES_ON_UNSUPPORTED_PLATFORM
+- DEPLOY_TOOL_OPTIONS ${deploy_tool_options_arg}
+-)
+-
+-install(SCRIPT ${deploy_script})
+-
+ #-------------------------------------------------------------------------------
+ # Packaging
+ #-------------------------------------------------------------------------------
+-- 
+2.47.2
+
diff --git a/pkgs/by-name/se/serial-studio/0002-Connect-Button-Fix.patch b/pkgs/by-name/se/serial-studio/0002-Connect-Button-Fix.patch
new file mode 100644
index 000000000000..d1cbf622909f
--- /dev/null
+++ b/pkgs/by-name/se/serial-studio/0002-Connect-Button-Fix.patch
@@ -0,0 +1,16 @@
+diff --git a/app/qml/MainWindow/Panes/Toolbar.qml b/app/qml/MainWindow/Panes/Toolbar.qml
+index 9b59c0c2..fa428a2f 100644
+--- a/app/qml/MainWindow/Panes/Toolbar.qml
++++ b/app/qml/MainWindow/Panes/Toolbar.qml
+@@ -320,7 +320,7 @@ Rectangle {
+       font: Cpp_Misc_CommonFonts.boldUiFont
+       Layout.minimumWidth: metrics.width + 16
+       Layout.maximumWidth: metrics.width + 16
+-      enabled: Cpp_IO_Manager.configurationOk && !Cpp_CSV_Player.isOpen && !Cpp_MQTT_Client.isSubscribed
++      enabled: Cpp_IO_Manager.configurationOk && !Cpp_CSV_Player.isOpen
+       text: checked ? qsTr("Disconnect") : qsTr("Connect")
+       icon.source: checked ? "qrc:/rcc/icons/toolbar/connect.svg" :
+                              "qrc:/rcc/icons/toolbar/disconnect.svg"
+-- 
+2.47.2
+
diff --git a/pkgs/by-name/se/serial-studio/package.nix b/pkgs/by-name/se/serial-studio/package.nix
new file mode 100644
index 000000000000..795c5d73dd38
--- /dev/null
+++ b/pkgs/by-name/se/serial-studio/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "serial-studio";
+  version = "3.0.6";
+
+  src = fetchFromGitHub {
+    owner = "Serial-Studio";
+    repo = "Serial-Studio";
+    rev = "v${version}";
+    hash = "sha256-q3RWy3HRs5NG0skFb7PSv8jK5pI5rtbccP8j38l8kjM=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+    pkg-config
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtsvg
+    qt6.qtgraphs
+    qt6.qtlocation
+    qt6.qtconnectivity
+    qt6.qttools
+    qt6.qtserialport
+    qt6.qtpositioning
+  ];
+
+  patches = [
+    ./0001-CMake-Deploy-Fix.patch
+    ./0002-Connect-Button-Fix.patch
+  ];
+
+  meta = with lib; {
+    description = "Multi-purpose serial data visualization & processing program";
+    mainProgram = "serial-studio";
+    homepage = "https://serial-studio.github.io/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a6867e25b744..e7f372b54a07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18086,8 +18086,6 @@ with pkgs;
     pinentry = pinentry-curses;
   };
 
-  serial-studio = libsForQt5.callPackage ../applications/misc/serial-studio { };
-
   maphosts = callPackage ../tools/networking/maphosts { };
 
   tora = libsForQt5.callPackage ../development/tools/tora { };
