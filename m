From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] lomiri.lomiri-notes-app: init at 1.0.1-unstable-2026-03-26
Date: Sat, 07 Sep 2024 22:01:45 +0000
Message-ID: <340391.patch.531a6dcaf5d9@nixpkgs.nixlore.dev>
In-Reply-To: <340391@nixpkgs.nixlore.dev>
References: <340391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340391/commits/531a6dcaf5d9e6c0c7e8b5eecd9afe71b01eaca6
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/lomiri-notes-app/default.nix | 150 ++++++++++++++++++
 pkgs/desktops/lomiri/default.nix              |   1 +
 2 files changed, 151 insertions(+)
 create mode 100644 pkgs/desktops/lomiri/applications/lomiri-notes-app/default.nix

diff --git a/pkgs/desktops/lomiri/applications/lomiri-notes-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-notes-app/default.nix
new file mode 100644
index 000000000000..130daa85493b
--- /dev/null
+++ b/pkgs/desktops/lomiri/applications/lomiri-notes-app/default.nix
@@ -0,0 +1,150 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  unstableGitUpdater,
+  accounts-qml-module,
+  boost,
+  cmake,
+  gettext,
+  lomiri-content-hub,
+  lomiri-indicator-network,
+  lomiri-online-accounts-unwrapped,
+  lomiri-push-qml,
+  lomiri-ui-toolkit,
+  openssl,
+  pkg-config,
+  qqc2-suru-style,
+  qtbase,
+  qtdeclarative,
+  qtpim,
+  qtsvg,
+  qtwebsockets,
+  wrapQtAppsHook,
+  writableTmpDirAsHomeHook,
+  xvfb-run,
+}:
+
+let
+  listToQtVar = suffix: lib.makeSearchPathOutput "bin" suffix;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lomiri-notes-app";
+  version = "1.0.1-unstable-2026-03-26";
+
+  src = fetchFromGitLab {
+    owner = "ubports";
+    repo = "development/apps/lomiri-notes-app";
+    rev = "4b8a3825b1a1710e2ccebde06a63463977bda4e5";
+    hash = "sha256-w7Hy8IEHOaEwLi09/LzkvyjWWi39GY66a7GAyOrukF0=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'QT_IMPORTS_DIR "''${CMAKE_INSTALL_LIBDIR}/qt5/qml"' 'QT_IMPORTS_DIR "${qtbase.qtQmlPrefix}"'
+  ''
+  # Needs to be in a different place, and named differently
+  + ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'set(ACCOUNT_QML_PLUGIN_DIR ''${CMAKE_INSTALL_DATADIR}/accounts/qml-plugins)' \
+        'set(ACCOUNT_QML_PLUGIN_DIR ''${CMAKE_INSTALL_DATADIR}/lomiri-online-accounts/qml-plugins)'
+
+    substituteInPlace src/account-plugin/CMakeLists.txt \
+      --replace-fail \
+        'DESTINATION ''${ACCOUNT_QML_PLUGIN_DIR}/''${EVERNOTE_ACCOUNT_NAME}' \
+        'DESTINATION ''${ACCOUNT_QML_PLUGIN_DIR}/''${EVERNOTE_PROVIDER_ID}'
+  ''
+  + ''
+    substituteInPlace tests/qml/CMakeLists.txt \
+      --replace-fail 'NO_DEFAULT_PATH' ""
+
+    substituteInPlace tests/qml/tst_NotebooksDelegate.qml \
+      --replace-fail 'delegate: NotebooksDelegate' 'delegate: NotebookDelegate'
+  ''
+  + lib.optionalString (!finalAttrs.finalPackage.doCheck) ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'add_subdirectory(tests)' '#add_subdirectory(tests)'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    gettext
+    pkg-config
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    boost
+    openssl
+    qtbase
+    qtpim
+
+    # Plugin
+    qtsvg
+
+    # QML
+    accounts-qml-module
+    lomiri-content-hub
+    lomiri-indicator-network
+    lomiri-online-accounts-unwrapped
+    lomiri-push-qml
+    lomiri-ui-toolkit
+    qqc2-suru-style
+    qtwebsockets
+  ];
+
+  nativeCheckInputs = [
+    qtdeclarative # qmltestrunner
+    writableTmpDirAsHomeHook
+    xvfb-run
+  ];
+
+  cmakeFlags = [
+    (lib.strings.cmakeBool "CLICK_MODE" false)
+    (lib.strings.cmakeBool "INSTALL_TESTS" false)
+    (lib.strings.cmakeBool "USE_XVFB" true)
+  ];
+
+  # Tests seem broken, have been left disabled since 2022
+  doCheck = false;
+
+  # xvfb-run in parallel
+  enableParallelChecking = false;
+
+  preCheck = ''
+    export QT_PLUGIN_PATH=${
+      listToQtVar qtbase.qtPluginPrefix [
+        qtbase
+        qtsvg
+      ]
+    }
+    export QML2_IMPORT_PATH=${
+      listToQtVar qtbase.qtQmlPrefix [
+        accounts-qml-module
+        lomiri-content-hub
+        lomiri-indicator-network
+        lomiri-online-accounts-unwrapped
+        lomiri-push-qml
+        lomiri-ui-toolkit
+        qqc2-suru-style
+        qtwebsockets
+      ]
+    }
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
+
+  meta = {
+    description = "Advanced note taking application for Ubuntu Touch devices";
+    homepage = "https://gitlab.com/ubports/development/apps/lomiri-notes-app";
+    license = lib.licenses.gpl3Only;
+    teams = [ lib.teams.lomiri ];
+    platforms = lib.platforms.linux;
+    mainProgram = "lomiri-notes-app";
+  };
+})
diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index a8867bec20c0..598b5101a7c5 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -69,6 +69,7 @@ let
       lomiri-gallery-app = callPackage ./applications/lomiri-gallery-app { };
       lomiri-mediaplayer-app = callPackage ./applications/lomiri-mediaplayer-app { };
       lomiri-music-app = callPackage ./applications/lomiri-music-app { };
+      lomiri-notes-app = callPackage ./applications/lomiri-notes-app { };
       lomiri-system-settings-online-accounts =
         callPackage ./applications/lomiri-system-settings/plugins/lomiri-system-settings-online-accounts.nix
           { };
