From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] monero-gui: move to pkgs/by-name
Date: Tue, 06 May 2025 01:37:57 +0000
Message-ID: <404534.patch.3b2a2472d4c4@nixpkgs.nixlore.dev>
In-Reply-To: <404534@nixpkgs.nixlore.dev>
References: <404534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404534/commits/3b2a2472d4c4de82879329c9c063bf8fc1b66c98
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/monero-gui/default.nix        | 157 ------------------
 .../monero-gui/move-log-file.patch            |  14 --
 .../monero-gui/use-system-libquirc.patch      |  37 -----
 .../by-name/mo/monero-gui/move-log-file.patch |  14 ++
 pkgs/by-name/mo/monero-gui/package.nix        | 148 +++++++++++++++++
 .../mo/monero-gui/use-system-libquirc.patch   |  37 +++++
 pkgs/top-level/all-packages.nix               |   2 -
 7 files changed, 199 insertions(+), 210 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/monero-gui/default.nix
 delete mode 100644 pkgs/applications/blockchains/monero-gui/move-log-file.patch
 delete mode 100644 pkgs/applications/blockchains/monero-gui/use-system-libquirc.patch
 create mode 100644 pkgs/by-name/mo/monero-gui/move-log-file.patch
 create mode 100644 pkgs/by-name/mo/monero-gui/package.nix
 create mode 100644 pkgs/by-name/mo/monero-gui/use-system-libquirc.patch

diff --git a/pkgs/applications/blockchains/monero-gui/default.nix b/pkgs/applications/blockchains/monero-gui/default.nix
deleted file mode 100644
index 0b2df56aa999..000000000000
--- a/pkgs/applications/blockchains/monero-gui/default.nix
+++ /dev/null
@@ -1,157 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  makeDesktopItem,
-  boost186,
-  cmake,
-  libgcrypt,
-  libgpg-error,
-  libsodium,
-  miniupnpc,
-  monero-cli,
-  pkg-config,
-  qtbase,
-  qtdeclarative,
-  qtgraphicaleffects,
-  qtmacextras,
-  qtmultimedia,
-  qtquickcontrols,
-  qtquickcontrols2,
-  qttools,
-  qtxmlpatterns,
-  quirc,
-  randomx,
-  rapidjson,
-  stdenv,
-  unbound,
-  wrapQtAppsHook,
-  zeromq,
-
-  trezorSupport ? true,
-  hidapi,
-  libusb1,
-  protobuf_21,
-  python3,
-  udev,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "monero-gui";
-  version = "0.18.4.0";
-
-  src = fetchFromGitHub {
-    owner = "monero-project";
-    repo = "monero-gui";
-    rev = "v${version}";
-    hash = "sha256-JwYx5TjGp3VPPSgjN0+w1A4RoZGm7A73Gpg44fre1/c=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-    (lib.getDev qttools)
-  ];
-
-  buildInputs =
-    [
-      boost186 # uses boost/asio/io_service.hpp
-      libgcrypt
-      libgpg-error
-      libsodium
-      miniupnpc
-      qtbase
-      qtdeclarative
-      qtgraphicaleffects
-      qtmultimedia
-      qtquickcontrols
-      qtquickcontrols2
-      qtxmlpatterns
-      quirc
-      randomx
-      rapidjson
-      unbound
-      zeromq
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ qtmacextras ]
-    ++ lib.optionals trezorSupport [
-      hidapi
-      libusb1
-      protobuf_21
-      python3
-    ]
-    ++ lib.optionals (trezorSupport && stdenv.hostPlatform.isLinux) [
-      udev
-    ];
-
-  postUnpack = ''
-    # copy monero sources here
-    # (needs to be writable)
-    cp -r ${monero-cli.source}/* source/monero
-    chmod -R +w source/monero
-  '';
-
-  patches = [
-    ./move-log-file.patch
-    ./use-system-libquirc.patch
-  ];
-
-  postPatch = ''
-    # set monero-gui version
-    substituteInPlace src/version.js.in \
-       --replace '@VERSION_TAG_GUI@' '${version}'
-
-    # use monerod from the monero package
-    substituteInPlace src/daemon/DaemonManager.cpp \
-      --replace 'QApplication::applicationDirPath() + "' '"${monero-cli}/bin'
-
-    # 1: only build external deps, *not* the full monero
-    # 2: use nixpkgs libraries
-    substituteInPlace CMakeLists.txt \
-      --replace 'add_subdirectory(monero)' \
-                'add_subdirectory(monero EXCLUDE_FROM_ALL)' \
-      --replace 'add_subdirectory(external)' ""
-  '';
-
-  cmakeFlags =
-    [ "-DARCH=default" ]
-    ++ lib.optional trezorSupport [
-      # fix build on recent gcc versions
-      "-DCMAKE_CXX_FLAGS=-fpermissive"
-    ];
-
-  desktopItem = makeDesktopItem {
-    name = "monero-wallet-gui";
-    exec = "monero-wallet-gui";
-    icon = "monero";
-    desktopName = "Monero";
-    genericName = "Wallet";
-    categories = [
-      "Network"
-      "Utility"
-    ];
-  };
-
-  postInstall = ''
-    # install desktop entry
-    install -Dm644 -t $out/share/applications \
-      ${desktopItem}/share/applications/*
-
-    # install icons
-    for n in 16 24 32 48 64 96 128 256; do
-      size=$n"x"$n
-      install -Dm644 \
-        $src/images/appicons/$size.png \
-        $out/share/icons/hicolor/$size/apps/monero.png
-    done;
-  '';
-
-  meta = {
-    description = "Private, secure, untraceable currency";
-    homepage = "https://getmonero.org/";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ rnhmjoj ];
-    mainProgram = "monero-wallet-gui";
-  };
-}
diff --git a/pkgs/applications/blockchains/monero-gui/move-log-file.patch b/pkgs/applications/blockchains/monero-gui/move-log-file.patch
deleted file mode 100644
index 6d3313624e37..000000000000
--- a/pkgs/applications/blockchains/monero-gui/move-log-file.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/src/main/main.cpp b/src/main/main.cpp
-index c5210e5f..45794d72 100644
---- a/src/main/main.cpp
-+++ b/src/main/main.cpp
-@@ -220,6 +220,9 @@ int main(int argc, char *argv[])
-     QCommandLineOption logPathOption(QStringList() << "l" << "log-file",
-         QCoreApplication::translate("main", "Log to specified file"),
-         QCoreApplication::translate("main", "file"));
-+    logPathOption.setDefaultValue(
-+        QStandardPaths::writableLocation(QStandardPaths::CacheLocation)
-+        + "/monero-wallet-gui.log");
- 
-     QCommandLineOption testQmlOption("test-qml");
-     testQmlOption.setFlags(QCommandLineOption::HiddenFromHelp);
diff --git a/pkgs/applications/blockchains/monero-gui/use-system-libquirc.patch b/pkgs/applications/blockchains/monero-gui/use-system-libquirc.patch
deleted file mode 100644
index b60057294b10..000000000000
--- a/pkgs/applications/blockchains/monero-gui/use-system-libquirc.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git a/src/QR-Code-scanner/CMakeLists.txt b/src/QR-Code-scanner/CMakeLists.txt
-index 15e288df..2e9b3305 100644
---- a/src/QR-Code-scanner/CMakeLists.txt
-+++ b/src/QR-Code-scanner/CMakeLists.txt
-@@ -1,11 +1,18 @@
-+find_library(QUIRC_LIBRARY quirc REQUIRED)
-+find_path(QUIRC_INCLUDE_DIR quirc.h REQUIRED)
-+
- add_library(qrdecoder STATIC
-     Decoder.cpp
- )
-+target_include_directories(qrdecoder
-+    PUBLIC
-+        ${QUIRC_INCLUDE_DIR}
-+)
- target_link_libraries(qrdecoder
-     PUBLIC
-         Qt5::Gui
-     PRIVATE
--        quirc
-+        ${QUIRC_LIBRARY}
- )
- 
- if(WITH_SCANNER)
-diff --git a/src/QR-Code-scanner/Decoder.cpp b/src/QR-Code-scanner/Decoder.cpp
-index 1bb99140..353ca189 100644
---- a/src/QR-Code-scanner/Decoder.cpp
-+++ b/src/QR-Code-scanner/Decoder.cpp
-@@ -30,7 +30,7 @@
- 
- #include <limits>
- 
--#include "quirc.h"
-+#include <quirc.h>
- 
- QrDecoder::QrDecoder()
-     : m_qr(quirc_new())
diff --git a/pkgs/by-name/mo/monero-gui/move-log-file.patch b/pkgs/by-name/mo/monero-gui/move-log-file.patch
new file mode 100644
index 000000000000..6d3313624e37
--- /dev/null
+++ b/pkgs/by-name/mo/monero-gui/move-log-file.patch
@@ -0,0 +1,14 @@
+diff --git a/src/main/main.cpp b/src/main/main.cpp
+index c5210e5f..45794d72 100644
+--- a/src/main/main.cpp
++++ b/src/main/main.cpp
+@@ -220,6 +220,9 @@ int main(int argc, char *argv[])
+     QCommandLineOption logPathOption(QStringList() << "l" << "log-file",
+         QCoreApplication::translate("main", "Log to specified file"),
+         QCoreApplication::translate("main", "file"));
++    logPathOption.setDefaultValue(
++        QStandardPaths::writableLocation(QStandardPaths::CacheLocation)
++        + "/monero-wallet-gui.log");
+ 
+     QCommandLineOption testQmlOption("test-qml");
+     testQmlOption.setFlags(QCommandLineOption::HiddenFromHelp);
diff --git a/pkgs/by-name/mo/monero-gui/package.nix b/pkgs/by-name/mo/monero-gui/package.nix
new file mode 100644
index 000000000000..d1683b09a684
--- /dev/null
+++ b/pkgs/by-name/mo/monero-gui/package.nix
@@ -0,0 +1,148 @@
+{
+  lib,
+  fetchFromGitHub,
+  makeDesktopItem,
+  boost186,
+  cmake,
+  libgcrypt,
+  libgpg-error,
+  libsodium,
+  miniupnpc,
+  monero-cli,
+  pkg-config,
+  qt5,
+  quirc,
+  randomx,
+  rapidjson,
+  stdenv,
+  unbound,
+  zeromq,
+
+  trezorSupport ? true,
+  hidapi,
+  libusb1,
+  protobuf_21,
+  python3,
+  udev,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "monero-gui";
+  version = "0.18.4.0";
+
+  src = fetchFromGitHub {
+    owner = "monero-project";
+    repo = "monero-gui";
+    rev = "v${version}";
+    hash = "sha256-JwYx5TjGp3VPPSgjN0+w1A4RoZGm7A73Gpg44fre1/c=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt5.wrapQtAppsHook
+    (lib.getDev qt5.qttools)
+  ];
+
+  buildInputs =
+    [
+      boost186 # uses boost/asio/io_service.hpp
+      libgcrypt
+      libgpg-error
+      libsodium
+      miniupnpc
+      qt5.qtbase
+      qt5.qtdeclarative
+      qt5.qtgraphicaleffects
+      qt5.qtmultimedia
+      qt5.qtquickcontrols
+      qt5.qtquickcontrols2
+      qt5.qtxmlpatterns
+      quirc
+      randomx
+      rapidjson
+      unbound
+      zeromq
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ qt5.qtmacextras ]
+    ++ lib.optionals trezorSupport [
+      hidapi
+      libusb1
+      protobuf_21
+      python3
+    ]
+    ++ lib.optionals (trezorSupport && stdenv.hostPlatform.isLinux) [
+      udev
+    ];
+
+  postUnpack = ''
+    # copy monero sources here
+    # (needs to be writable)
+    cp -r ${monero-cli.source}/* source/monero
+    chmod -R +w source/monero
+  '';
+
+  patches = [
+    ./move-log-file.patch
+    ./use-system-libquirc.patch
+  ];
+
+  postPatch = ''
+    # set monero-gui version
+    substituteInPlace src/version.js.in \
+       --replace '@VERSION_TAG_GUI@' '${version}'
+
+    # use monerod from the monero package
+    substituteInPlace src/daemon/DaemonManager.cpp \
+      --replace 'QApplication::applicationDirPath() + "' '"${monero-cli}/bin'
+
+    # 1: only build external deps, *not* the full monero
+    # 2: use nixpkgs libraries
+    substituteInPlace CMakeLists.txt \
+      --replace 'add_subdirectory(monero)' \
+                'add_subdirectory(monero EXCLUDE_FROM_ALL)' \
+      --replace 'add_subdirectory(external)' ""
+  '';
+
+  cmakeFlags =
+    [ "-DARCH=default" ]
+    ++ lib.optional trezorSupport [
+      # fix build on recent gcc versions
+      "-DCMAKE_CXX_FLAGS=-fpermissive"
+    ];
+
+  desktopItem = makeDesktopItem {
+    name = "monero-wallet-gui";
+    exec = "monero-wallet-gui";
+    icon = "monero";
+    desktopName = "Monero";
+    genericName = "Wallet";
+    categories = [
+      "Network"
+      "Utility"
+    ];
+  };
+
+  postInstall = ''
+    # install desktop entry
+    install -Dm644 -t $out/share/applications \
+      ${desktopItem}/share/applications/*
+
+    # install icons
+    for n in 16 24 32 48 64 96 128 256; do
+      size=$n"x"$n
+      install -Dm644 \
+        $src/images/appicons/$size.png \
+        $out/share/icons/hicolor/$size/apps/monero.png
+    done;
+  '';
+
+  meta = {
+    description = "Private, secure, untraceable currency";
+    homepage = "https://getmonero.org/";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ rnhmjoj ];
+    mainProgram = "monero-wallet-gui";
+  };
+}
diff --git a/pkgs/by-name/mo/monero-gui/use-system-libquirc.patch b/pkgs/by-name/mo/monero-gui/use-system-libquirc.patch
new file mode 100644
index 000000000000..b60057294b10
--- /dev/null
+++ b/pkgs/by-name/mo/monero-gui/use-system-libquirc.patch
@@ -0,0 +1,37 @@
+diff --git a/src/QR-Code-scanner/CMakeLists.txt b/src/QR-Code-scanner/CMakeLists.txt
+index 15e288df..2e9b3305 100644
+--- a/src/QR-Code-scanner/CMakeLists.txt
++++ b/src/QR-Code-scanner/CMakeLists.txt
+@@ -1,11 +1,18 @@
++find_library(QUIRC_LIBRARY quirc REQUIRED)
++find_path(QUIRC_INCLUDE_DIR quirc.h REQUIRED)
++
+ add_library(qrdecoder STATIC
+     Decoder.cpp
+ )
++target_include_directories(qrdecoder
++    PUBLIC
++        ${QUIRC_INCLUDE_DIR}
++)
+ target_link_libraries(qrdecoder
+     PUBLIC
+         Qt5::Gui
+     PRIVATE
+-        quirc
++        ${QUIRC_LIBRARY}
+ )
+ 
+ if(WITH_SCANNER)
+diff --git a/src/QR-Code-scanner/Decoder.cpp b/src/QR-Code-scanner/Decoder.cpp
+index 1bb99140..353ca189 100644
+--- a/src/QR-Code-scanner/Decoder.cpp
++++ b/src/QR-Code-scanner/Decoder.cpp
+@@ -30,7 +30,7 @@
+ 
+ #include <limits>
+ 
+-#include "quirc.h"
++#include <quirc.h>
+ 
+ QrDecoder::QrDecoder()
+     : m_qr(quirc_new())
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6215f373cde0..e85982fcc56f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14846,8 +14846,6 @@ with pkgs;
 
   ledger-agent = with python3Packages; toPythonApplication ledger-agent;
 
-  monero-gui = libsForQt5.callPackage ../applications/blockchains/monero-gui { };
-
   napari = with python3Packages; toPythonApplication napari;
 
   nano-wallet = libsForQt5.callPackage ../applications/blockchains/nano-wallet { };
