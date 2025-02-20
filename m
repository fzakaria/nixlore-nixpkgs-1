From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lomiri.lomiri-indicator-transfer-buteo: init at 0.4
Date: Thu, 20 Feb 2025 22:36:28 +0000
Message-ID: <383771.patch.373ed6946c4a@nixpkgs.nixlore.dev>
In-Reply-To: <383771@nixpkgs.nixlore.dev>
References: <383771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383771/commits/373ed6946c4a499a34b2a6014d3eb77bbb190ade
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/default.nix              |   3 +
 ...fer-buteo-Drop-qt5_use_modules-usage.patch |  38 +++++++
 .../lomiri-indicator-transfer-buteo.nix       | 101 ++++++++++++++++++
 3 files changed, 142 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/services/lomiri-indicator-transfer/plugins/1001-lomiri-indicator-transfer-buteo-Drop-qt5_use_modules-usage.patch
 create mode 100644 pkgs/desktops/lomiri/services/lomiri-indicator-transfer/plugins/lomiri-indicator-transfer-buteo.nix

diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index f5cb3ae36019..53a75277e21a 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -65,6 +65,9 @@ let
       lomiri-history-service = callPackage ./services/lomiri-history-service { };
       lomiri-indicator-network = callPackage ./services/lomiri-indicator-network { };
       lomiri-indicator-transfer-unwrapped = callPackage ./services/lomiri-indicator-transfer { };
+      lomiri-indicator-transfer-buteo =
+        callPackage ./services/lomiri-indicator-transfer/plugins/lomiri-indicator-transfer-buteo.nix
+          { };
       lomiri-polkit-agent = callPackage ./services/lomiri-polkit-agent { };
       lomiri-telephony-service = callPackage ./services/lomiri-telephony-service { };
       lomiri-thumbnailer = callPackage ./services/lomiri-thumbnailer { };
diff --git a/pkgs/desktops/lomiri/services/lomiri-indicator-transfer/plugins/1001-lomiri-indicator-transfer-buteo-Drop-qt5_use_modules-usage.patch b/pkgs/desktops/lomiri/services/lomiri-indicator-transfer/plugins/1001-lomiri-indicator-transfer-buteo-Drop-qt5_use_modules-usage.patch
new file mode 100644
index 000000000000..734d92f2f5e2
--- /dev/null
+++ b/pkgs/desktops/lomiri/services/lomiri-indicator-transfer/plugins/1001-lomiri-indicator-transfer-buteo-Drop-qt5_use_modules-usage.patch
@@ -0,0 +1,38 @@
+From 59734a33cebb317f06af2342cadea792cba69bd0 Mon Sep 17 00:00:00 2001
+From: OPNA2608 <opna2608@protonmail.com>
+Date: Thu, 20 Feb 2025 19:42:49 +0100
+Subject: [PATCH] tests/CMakeLists.txt: Drop qt5_use_modules usage
+
+---
+ tests/CMakeLists.txt | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index 75a9712..00a3df9 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -1,3 +1,5 @@
++find_package(Qt5Test REQUIRED)
++
+ add_executable(tst-transfer-plugin
+     tst-transfer-plugin.cpp
+     ${CMAKE_SOURCE_DIR}/src/buteo-source.cpp
+@@ -7,6 +9,7 @@ add_executable(tst-transfer-plugin
+ target_link_libraries(tst-transfer-plugin
+     Qt5::Core
+     Qt5::DBus
++    Qt5::Test
+     Qt5::Xml
+     ${GMODULE_LIBRARIES}
+     ${TRANSFER_INDICATOR_LIBRARIES}
+@@ -22,7 +25,6 @@ include_directories(
+     ${ACCOUNTS_QT5_INCLUDE_DIRS}
+ )
+ 
+-qt5_use_modules(tst-transfer-plugin Core Test)
+ add_definitions(-std=c++11)
+ 
+ find_program(DBUS_RUNNER_BIN dbus-test-runner)
+-- 
+2.47.2
+
diff --git a/pkgs/desktops/lomiri/services/lomiri-indicator-transfer/plugins/lomiri-indicator-transfer-buteo.nix b/pkgs/desktops/lomiri/services/lomiri-indicator-transfer/plugins/lomiri-indicator-transfer-buteo.nix
new file mode 100644
index 000000000000..3ed8e37a6e90
--- /dev/null
+++ b/pkgs/desktops/lomiri/services/lomiri-indicator-transfer/plugins/lomiri-indicator-transfer-buteo.nix
@@ -0,0 +1,101 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gitUpdater,
+  accounts-qt,
+  cmake,
+  dbus,
+  dbus-test-runner,
+  gettext,
+  gobject-introspection,
+  lomiri-indicator-transfer-unwrapped,
+  lomiri-url-dispatcher,
+  pkg-config,
+  properties-cpp,
+  python3,
+  qtbase,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lomiri-indicator-transfer-buteo";
+  version = "0.4";
+
+  src = fetchFromGitLab {
+    owner = "ubports";
+    repo = "development/core/lomiri-indicator-transfer-buteo";
+    tag = finalAttrs.version;
+    hash = "sha256-2T7fUakO0KYGEO3Ggjw1MAugnFGYzqlS+xZejbkVDVA=";
+  };
+
+  patches = [
+    ./1001-lomiri-indicator-transfer-buteo-Drop-qt5_use_modules-usage.patch
+  ];
+
+  postPatch =
+    ''
+      substituteInPlace src/CMakeLists.txt \
+        --replace-fail 'pkg-config --variable=plugindir lomiri-indicator-transfer' 'pkg-config --define-variable=prefix=''${CMAKE_INSTALL_PREFIX} --variable=plugindir lomiri-indicator-transfer'
+    ''
+    + (
+      if finalAttrs.finalPackage.doCheck then
+        ''
+          patchShebangs tests/buteo-syncfw.py
+        ''
+      else
+        ''
+          substituteInPlace CMakeLists.txt \
+            --replace-fail 'add_subdirectory(tests)' '# add_subdirectory(tests)'
+        ''
+    );
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+    pkg-config
+  ];
+
+  buildInputs = [
+    accounts-qt
+    lomiri-indicator-transfer-unwrapped
+    lomiri-url-dispatcher
+    properties-cpp
+    qtbase
+  ];
+
+  nativeCheckInputs = [
+    dbus
+    dbus-test-runner
+    gobject-introspection
+    (python3.withPackages (
+      ps: with ps; [
+        dbus-python
+        pygobject3
+      ]
+    ))
+  ];
+
+  dontWrapQtApps = true;
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  # To make accounts-qt abit happier
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
+    description = "Buteo plugin for the Lomiri Transfer Indicator";
+    homepage = "https://gitlab.com/ubports/development/core/lomiri-indicator-transfer-buteo";
+    changelog = "https://gitlab.com/ubports/development/core/lomiri-indicator-transfer-buteo/-/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    maintainers = lib.teams.lomiri.members;
+    platforms = lib.platforms.linux;
+  };
+})
