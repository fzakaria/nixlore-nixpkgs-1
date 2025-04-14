From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] keepassxc: move to by-name
Date: Mon, 14 Apr 2025 15:49:07 +0000
Message-ID: <398600.patch.e84975934b30@nixpkgs.nixlore.dev>
In-Reply-To: <398600@nixpkgs.nixlore.dev>
References: <398600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398600/commits/e84975934b30a37bc917f92501c089fd903983ad
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/keepassxc/darwin.patch |  37 ----
 pkgs/applications/misc/keepassxc/default.nix  | 176 ------------------
 .../firefox-native-messaging-host.json        |   9 -
 pkgs/by-name/ke/keepassxc/darwin.patch        |  37 ++++
 .../firefox-native-messaging-host.json        |   9 +
 pkgs/by-name/ke/keepassxc/package.nix         | 172 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 7 files changed, 218 insertions(+), 226 deletions(-)
 delete mode 100644 pkgs/applications/misc/keepassxc/darwin.patch
 delete mode 100644 pkgs/applications/misc/keepassxc/default.nix
 delete mode 100644 pkgs/applications/misc/keepassxc/firefox-native-messaging-host.json
 create mode 100644 pkgs/by-name/ke/keepassxc/darwin.patch
 create mode 100644 pkgs/by-name/ke/keepassxc/firefox-native-messaging-host.json
 create mode 100644 pkgs/by-name/ke/keepassxc/package.nix

diff --git a/pkgs/applications/misc/keepassxc/darwin.patch b/pkgs/applications/misc/keepassxc/darwin.patch
deleted file mode 100644
index 1ec7db586363..000000000000
--- a/pkgs/applications/misc/keepassxc/darwin.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 74b1a7ff..0a713a32 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -307,6 +307,7 @@ if(MINGW)
-     set(PLUGIN_INSTALL_DIR ".")
-     set(DATA_INSTALL_DIR "share")
- elseif(APPLE AND WITH_APP_BUNDLE)
-+    set(CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}/Applications")
-     set(BUNDLE_INSTALL_DIR "${PROGNAME}.app/Contents")
-     set(CMAKE_INSTALL_MANDIR "${BUNDLE_INSTALL_DIR}/Resources/man")
-     set(CLI_INSTALL_DIR "${BUNDLE_INSTALL_DIR}/MacOS")
-@@ -470,11 +470,6 @@ set(CMAKE_AUTORCC ON)
- 
- if(APPLE)
-     set(CMAKE_MACOSX_RPATH TRUE)
--    find_program(MACDEPLOYQT_EXE macdeployqt HINTS ${Qt5_PREFIX}/bin ${Qt5_PREFIX}/tools/qt5/bin ENV PATH)
--    if(NOT MACDEPLOYQT_EXE)
--        message(FATAL_ERROR "macdeployqt is required to build on macOS")
--    endif()
--    message(STATUS "Using macdeployqt: ${MACDEPLOYQT_EXE}")
-     set(MACDEPLOYQT_EXTRA_BINARIES "")
- elseif(WIN32)
-     find_program(WINDEPLOYQT_EXE windeployqt HINTS ${Qt5_PREFIX}/bin ${Qt5_PREFIX}/tools/qt5/bin ENV PATH)
-diff --git a/src/post_install/CMakeLists.txt b/src/post_install/CMakeLists.txt
-index 359c891f..a6a061a3 100644
---- a/src/post_install/CMakeLists.txt
-+++ b/src/post_install/CMakeLists.txt
-@@ -1,7 +1,7 @@
- # The install commands in this subdirectory will be executed after all the install commands in the
- # current scope are ran. It is required for correct functtioning of macdeployqt.
- 
--if(APPLE AND WITH_APP_BUNDLE)
-+if(FALSE)
-     # Run macdeloyqt on the main app and any extra binaries and plugins as specified by the
-     # _MACDEPLOYQT_EXTRA_BINARIES global property.
-     # All install(TARGETS) calls should have already been called.
diff --git a/pkgs/applications/misc/keepassxc/default.nix b/pkgs/applications/misc/keepassxc/default.nix
deleted file mode 100644
index 42d69a6f863c..000000000000
--- a/pkgs/applications/misc/keepassxc/default.nix
+++ /dev/null
@@ -1,176 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  qttools,
-
-  apple-sdk_15,
-  asciidoctor,
-  botan3,
-  curl,
-  darwinMinVersionHook,
-  kio,
-  libXi,
-  libXtst,
-  libargon2,
-  libusb1,
-  minizip,
-  pcsclite,
-  pkg-config,
-  qrencode,
-  qtbase,
-  qtmacextras,
-  qtsvg,
-  qtx11extras,
-  readline,
-  wrapGAppsHook3,
-  wrapQtAppsHook,
-  zlib,
-
-  LocalAuthentication,
-
-  withKeePassBrowser ? true,
-  withKeePassBrowserPasskeys ? true,
-  withKeePassFDOSecrets ? true,
-  withKeePassKeeShare ? true,
-  withKeePassNetworking ? true,
-  withKeePassSSHAgent ? true,
-  withKeePassTouchID ? true,
-  withKeePassX11 ? true,
-  withKeePassYubiKey ? true,
-
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "keepassxc";
-  version = "2.7.10";
-
-  src = fetchFromGitHub {
-    owner = "keepassxreboot";
-    repo = "keepassxc";
-    rev = version;
-    hash = "sha256-FBoqCYNM/leN+w4aV0AJMx/G0bjHbI9KVWrnmq3NfaI=";
-  };
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang (toString [
-    "-Wno-old-style-cast"
-    "-Wno-error"
-    "-D__BIG_ENDIAN__=${if stdenv.hostPlatform.isBigEndian then "1" else "0"}"
-  ]);
-
-  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-rpath ${libargon2}/lib";
-
-  patches = [ ./darwin.patch ];
-
-  cmakeFlags =
-    [
-      "-DKEEPASSXC_BUILD_TYPE=Release"
-      "-DWITH_GUI_TESTS=ON"
-      "-DWITH_XC_UPDATECHECK=OFF"
-    ]
-    ++ (lib.optional (!withKeePassX11) "-DWITH_XC_X11=OFF")
-    ++ (lib.optional (withKeePassFDOSecrets && stdenv.hostPlatform.isLinux) "-DWITH_XC_FDOSECRETS=ON")
-    ++ (lib.optional (withKeePassYubiKey && stdenv.hostPlatform.isLinux) "-DWITH_XC_YUBIKEY=ON")
-    ++ (lib.optional withKeePassBrowser "-DWITH_XC_BROWSER=ON")
-    ++ (lib.optional withKeePassBrowserPasskeys "-DWITH_XC_BROWSER_PASSKEYS=ON")
-    ++ (lib.optional withKeePassKeeShare "-DWITH_XC_KEESHARE=ON")
-    ++ (lib.optional withKeePassNetworking "-DWITH_XC_NETWORKING=ON")
-    ++ (lib.optional withKeePassSSHAgent "-DWITH_XC_SSHAGENT=ON");
-
-  doCheck = true;
-  checkPhase = ''
-    runHook preCheck
-
-    export LC_ALL="en_US.UTF-8"
-    export QT_QPA_PLATFORM=offscreen
-    export QT_PLUGIN_PATH="${qtbase.bin}/${qtbase.qtPluginPrefix}"
-    # testcli, testgui and testkdbx4 are flaky - skip them all
-    # testautotype on darwin throws "QWidget: Cannot create a QWidget without QApplication"
-    make test ARGS+="-E 'testcli|testgui${lib.optionalString stdenv.hostPlatform.isDarwin "|testautotype|testkdbx4"}' --output-on-failure"
-
-    runHook postCheck
-  '';
-
-  nativeBuildInputs = [
-    asciidoctor
-    cmake
-    wrapQtAppsHook
-    qttools
-    pkg-config
-  ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) wrapGAppsHook3;
-
-  dontWrapGApps = true;
-  preFixup =
-    ''
-      qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      wrapQtApp "$out/Applications/KeePassXC.app/Contents/MacOS/KeePassXC"
-    '';
-
-  postInstall = lib.concatLines [
-    (lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p "$out/bin"
-      for program in keepassxc-cli keepassxc-proxy; do
-        ln -s "$out/Applications/KeePassXC.app/Contents/MacOS/$program" "$out/bin/$program"
-      done
-    '')
-
-    # See https://github.com/keepassxreboot/keepassxc/blob/cd7a53abbbb81e468efb33eb56eefc12739969b8/src/browser/NativeMessageInstaller.cpp#L317
-    (lib.optionalString withKeePassBrowser ''
-      mkdir -p "$out/lib/mozilla/native-messaging-hosts"
-      substituteAll "${./firefox-native-messaging-host.json}" "$out/lib/mozilla/native-messaging-hosts/org.keepassxc.keepassxc_browser.json"
-    '')
-  ];
-
-  buildInputs =
-    [
-      curl
-      botan3
-      kio
-      libXi
-      libXtst
-      libargon2
-      minizip
-      pcsclite
-      qrencode
-      qtbase
-      qtsvg
-      readline
-      zlib
-    ]
-    ++ lib.optional (stdenv.hostPlatform.isDarwin && withKeePassTouchID) LocalAuthentication
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      qtmacextras
-
-      apple-sdk_15
-      # ScreenCaptureKit, required by livekit, is only available on 12.3 and up:
-      # https://developer.apple.com/documentation/screencapturekit
-      (darwinMinVersionHook "12.3")
-    ]
-    ++ lib.optional stdenv.hostPlatform.isLinux libusb1
-    ++ lib.optional withKeePassX11 qtx11extras;
-
-  passthru.tests = nixosTests.keepassxc;
-
-  meta = with lib; {
-    description = "Offline password manager with many features";
-    longDescription = ''
-      A community fork of KeePassX, which is itself a port of KeePass Password Safe.
-      The goal is to extend and improve KeePassX with new features and bugfixes,
-      to provide a feature-rich, fully cross-platform and modern open-source password manager.
-      Accessible via native cross-platform GUI, CLI, has browser integration
-      using the KeePassXC Browser Extension (https://github.com/keepassxreboot/keepassxc-browser)
-    '';
-    homepage = "https://keepassxc.org/";
-    license = licenses.gpl2Plus;
-    mainProgram = "keepassxc";
-    maintainers = with maintainers; [
-      blankparticle
-      sigmasquadron
-    ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/applications/misc/keepassxc/firefox-native-messaging-host.json b/pkgs/applications/misc/keepassxc/firefox-native-messaging-host.json
deleted file mode 100644
index 70f1b26041f3..000000000000
--- a/pkgs/applications/misc/keepassxc/firefox-native-messaging-host.json
+++ /dev/null
@@ -1,9 +0,0 @@
-{
-    "name": "org.keepassxc.keepassxc_browser",
-    "description": "KeePassXC integration with native messaging support",
-    "path": "@out@/bin/keepassxc-proxy",
-    "type": "stdio",
-    "allowed_extensions": [
-        "keepassxc-browser@keepassxc.org"
-    ]
-}
diff --git a/pkgs/by-name/ke/keepassxc/darwin.patch b/pkgs/by-name/ke/keepassxc/darwin.patch
new file mode 100644
index 000000000000..1ec7db586363
--- /dev/null
+++ b/pkgs/by-name/ke/keepassxc/darwin.patch
@@ -0,0 +1,37 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 74b1a7ff..0a713a32 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -307,6 +307,7 @@ if(MINGW)
+     set(PLUGIN_INSTALL_DIR ".")
+     set(DATA_INSTALL_DIR "share")
+ elseif(APPLE AND WITH_APP_BUNDLE)
++    set(CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}/Applications")
+     set(BUNDLE_INSTALL_DIR "${PROGNAME}.app/Contents")
+     set(CMAKE_INSTALL_MANDIR "${BUNDLE_INSTALL_DIR}/Resources/man")
+     set(CLI_INSTALL_DIR "${BUNDLE_INSTALL_DIR}/MacOS")
+@@ -470,11 +470,6 @@ set(CMAKE_AUTORCC ON)
+ 
+ if(APPLE)
+     set(CMAKE_MACOSX_RPATH TRUE)
+-    find_program(MACDEPLOYQT_EXE macdeployqt HINTS ${Qt5_PREFIX}/bin ${Qt5_PREFIX}/tools/qt5/bin ENV PATH)
+-    if(NOT MACDEPLOYQT_EXE)
+-        message(FATAL_ERROR "macdeployqt is required to build on macOS")
+-    endif()
+-    message(STATUS "Using macdeployqt: ${MACDEPLOYQT_EXE}")
+     set(MACDEPLOYQT_EXTRA_BINARIES "")
+ elseif(WIN32)
+     find_program(WINDEPLOYQT_EXE windeployqt HINTS ${Qt5_PREFIX}/bin ${Qt5_PREFIX}/tools/qt5/bin ENV PATH)
+diff --git a/src/post_install/CMakeLists.txt b/src/post_install/CMakeLists.txt
+index 359c891f..a6a061a3 100644
+--- a/src/post_install/CMakeLists.txt
++++ b/src/post_install/CMakeLists.txt
+@@ -1,7 +1,7 @@
+ # The install commands in this subdirectory will be executed after all the install commands in the
+ # current scope are ran. It is required for correct functtioning of macdeployqt.
+ 
+-if(APPLE AND WITH_APP_BUNDLE)
++if(FALSE)
+     # Run macdeloyqt on the main app and any extra binaries and plugins as specified by the
+     # _MACDEPLOYQT_EXTRA_BINARIES global property.
+     # All install(TARGETS) calls should have already been called.
diff --git a/pkgs/by-name/ke/keepassxc/firefox-native-messaging-host.json b/pkgs/by-name/ke/keepassxc/firefox-native-messaging-host.json
new file mode 100644
index 000000000000..70f1b26041f3
--- /dev/null
+++ b/pkgs/by-name/ke/keepassxc/firefox-native-messaging-host.json
@@ -0,0 +1,9 @@
+{
+    "name": "org.keepassxc.keepassxc_browser",
+    "description": "KeePassXC integration with native messaging support",
+    "path": "@out@/bin/keepassxc-proxy",
+    "type": "stdio",
+    "allowed_extensions": [
+        "keepassxc-browser@keepassxc.org"
+    ]
+}
diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
new file mode 100644
index 000000000000..41c9cefb8e80
--- /dev/null
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -0,0 +1,172 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libsForQt5,
+
+  apple-sdk_15,
+  asciidoctor,
+  botan3,
+  curl,
+  darwinMinVersionHook,
+  libXi,
+  libXtst,
+  libargon2,
+  libusb1,
+  minizip,
+  pcsclite,
+  pkg-config,
+  qrencode,
+  readline,
+  wrapGAppsHook3,
+  zlib,
+
+  darwin,
+
+  withKeePassBrowser ? true,
+  withKeePassBrowserPasskeys ? true,
+  withKeePassFDOSecrets ? true,
+  withKeePassKeeShare ? true,
+  withKeePassNetworking ? true,
+  withKeePassSSHAgent ? true,
+  withKeePassTouchID ? true,
+  withKeePassX11 ? true,
+  withKeePassYubiKey ? true,
+
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "keepassxc";
+  version = "2.7.10";
+
+  src = fetchFromGitHub {
+    owner = "keepassxreboot";
+    repo = "keepassxc";
+    rev = version;
+    hash = "sha256-FBoqCYNM/leN+w4aV0AJMx/G0bjHbI9KVWrnmq3NfaI=";
+  };
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang (toString [
+    "-Wno-old-style-cast"
+    "-Wno-error"
+    "-D__BIG_ENDIAN__=${if stdenv.hostPlatform.isBigEndian then "1" else "0"}"
+  ]);
+
+  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-rpath ${libargon2}/lib";
+
+  patches = [ ./darwin.patch ];
+
+  cmakeFlags =
+    [
+      "-DKEEPASSXC_BUILD_TYPE=Release"
+      "-DWITH_GUI_TESTS=ON"
+      "-DWITH_XC_UPDATECHECK=OFF"
+    ]
+    ++ (lib.optional (!withKeePassX11) "-DWITH_XC_X11=OFF")
+    ++ (lib.optional (withKeePassFDOSecrets && stdenv.hostPlatform.isLinux) "-DWITH_XC_FDOSECRETS=ON")
+    ++ (lib.optional (withKeePassYubiKey && stdenv.hostPlatform.isLinux) "-DWITH_XC_YUBIKEY=ON")
+    ++ (lib.optional withKeePassBrowser "-DWITH_XC_BROWSER=ON")
+    ++ (lib.optional withKeePassBrowserPasskeys "-DWITH_XC_BROWSER_PASSKEYS=ON")
+    ++ (lib.optional withKeePassKeeShare "-DWITH_XC_KEESHARE=ON")
+    ++ (lib.optional withKeePassNetworking "-DWITH_XC_NETWORKING=ON")
+    ++ (lib.optional withKeePassSSHAgent "-DWITH_XC_SSHAGENT=ON");
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    export LC_ALL="en_US.UTF-8"
+    export QT_QPA_PLATFORM=offscreen
+    export QT_PLUGIN_PATH="${libsForQt5.qtbase.bin}/${libsForQt5.qtbase.qtPluginPrefix}"
+    # testcli, testgui and testkdbx4 are flaky - skip them all
+    # testautotype on darwin throws "QWidget: Cannot create a QWidget without QApplication"
+    make test ARGS+="-E 'testcli|testgui${lib.optionalString stdenv.hostPlatform.isDarwin "|testautotype|testkdbx4"}' --output-on-failure"
+
+    runHook postCheck
+  '';
+
+  nativeBuildInputs = [
+    asciidoctor
+    cmake
+    libsForQt5.wrapQtAppsHook
+    libsForQt5.qttools
+    pkg-config
+  ] ++ lib.optional (!stdenv.hostPlatform.isDarwin) wrapGAppsHook3;
+
+  dontWrapGApps = true;
+  preFixup =
+    ''
+      qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      wrapQtApp "$out/Applications/KeePassXC.app/Contents/MacOS/KeePassXC"
+    '';
+
+  postInstall = lib.concatLines [
+    (lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p "$out/bin"
+      for program in keepassxc-cli keepassxc-proxy; do
+        ln -s "$out/Applications/KeePassXC.app/Contents/MacOS/$program" "$out/bin/$program"
+      done
+    '')
+
+    # See https://github.com/keepassxreboot/keepassxc/blob/cd7a53abbbb81e468efb33eb56eefc12739969b8/src/browser/NativeMessageInstaller.cpp#L317
+    (lib.optionalString withKeePassBrowser ''
+      mkdir -p "$out/lib/mozilla/native-messaging-hosts"
+      substituteAll "${./firefox-native-messaging-host.json}" "$out/lib/mozilla/native-messaging-hosts/org.keepassxc.keepassxc_browser.json"
+    '')
+  ];
+
+  buildInputs =
+    [
+      curl
+      botan3
+      libsForQt5.kio
+      libXi
+      libXtst
+      libargon2
+      minizip
+      pcsclite
+      qrencode
+      libsForQt5.qtbase
+      libsForQt5.qtsvg
+      readline
+      zlib
+    ]
+    ++ lib.optional (
+      stdenv.hostPlatform.isDarwin && withKeePassTouchID
+    ) darwin.apple_sdk_11_0.frameworks.LocalAuthentication
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libsForQt5.qtmacextras
+
+      apple-sdk_15
+      # ScreenCaptureKit, required by livekit, is only available on 12.3 and up:
+      # https://developer.apple.com/documentation/screencapturekit
+      (darwinMinVersionHook "12.3")
+    ]
+    ++ lib.optional stdenv.hostPlatform.isLinux libusb1
+    ++ lib.optional withKeePassX11 libsForQt5.qtx11extras;
+
+  passthru.tests = nixosTests.keepassxc;
+
+  meta = with lib; {
+    description = "Offline password manager with many features";
+    longDescription = ''
+      A community fork of KeePassX, which is itself a port of KeePass Password Safe.
+      The goal is to extend and improve KeePassX with new features and bugfixes,
+      to provide a feature-rich, fully cross-platform and modern open-source password manager.
+      Accessible via native cross-platform GUI, CLI, has browser integration
+      using the KeePassXC Browser Extension (https://github.com/keepassxreboot/keepassxc-browser)
+    '';
+    homepage = "https://keepassxc.org/";
+    license = licenses.gpl2Plus;
+    mainProgram = "keepassxc";
+    maintainers = with maintainers; [
+      blankparticle
+      sigmasquadron
+    ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1fb79a10b39..dd685aa63674 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14201,10 +14201,6 @@ with pkgs;
     avahi = avahi.override { withLibdnssdCompat = true; };
   };
 
-  keepassxc = libsForQt5.callPackage ../applications/misc/keepassxc {
-    inherit (darwin.apple_sdk_11_0.frameworks) LocalAuthentication;
-  };
-
   evolution-data-server-gtk4 = evolution-data-server.override {
     withGtk3 = false;
     withGtk4 = true;
