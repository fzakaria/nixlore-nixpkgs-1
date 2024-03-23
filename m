From: "GiggleSquid" <jack.connors@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gridcoin-research: cleanup and refactor to use cmake
Date: Sat, 23 Mar 2024 01:43:11 +0000
Message-ID: <298240.patch.72e5e208d03e@nixpkgs.nixlore.dev>
In-Reply-To: <298240@nixpkgs.nixlore.dev>
References: <298240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298240/commits/72e5e208d03e4c9f9c50441edde5d6fa27e4dd61
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-fix-install-systemd.patch            | 13 +++
 .../blockchains/gridcoin-research/default.nix | 93 ++++++++++---------
 2 files changed, 64 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/applications/blockchains/gridcoin-research/0001-fix-install-systemd.patch

diff --git a/pkgs/applications/blockchains/gridcoin-research/0001-fix-install-systemd.patch b/pkgs/applications/blockchains/gridcoin-research/0001-fix-install-systemd.patch
new file mode 100644
index 000000000000..6ca141effd73
--- /dev/null
+++ b/pkgs/applications/blockchains/gridcoin-research/0001-fix-install-systemd.patch
@@ -0,0 +1,13 @@
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -269,7 +269,7 @@ if(ENABLE_DAEMON)
+             DESTINATION "${CMAKE_INSTALL_MANDIR}"
+         )
+         install(FILES "${CMAKE_SOURCE_DIR}/contrib/init/gridcoinresearchd.service"
+-            DESTINATION /lib/systemd/system
++            DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/systemd/system"
+         )
+     endif()
+ endif()
+-- 
+2.43.2
diff --git a/pkgs/applications/blockchains/gridcoin-research/default.nix b/pkgs/applications/blockchains/gridcoin-research/default.nix
index 4a5bd601ced7..49c3d184aca8 100644
--- a/pkgs/applications/blockchains/gridcoin-research/default.nix
+++ b/pkgs/applications/blockchains/gridcoin-research/default.nix
@@ -1,23 +1,23 @@
-{ fetchFromGitHub
-, stdenv
-, makeDesktopItem
-, lib
-, openssl
-, boost
-, curl
-, libevent
-, libzip
-, qrencode
-, qtbase
-, qttools
-, wrapQtAppsHook
-, autoreconfHook
-, pkg-config
-, libtool
-, miniupnpc
-, hexdump
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  wrapQtAppsHook,
+  autoPatchelfHook,
+  cmake,
+  pkg-config,
+  boost,
+  curl,
+  libzip,
+  miniupnpc,
+  openssl,
+  qrencode,
+  qtbase,
+  qttools,
+  secp256k1,
+  withGui ? true,
+  withUpnp ? false,
 }:
-
 stdenv.mkDerivation rec {
   pname = "gridcoin-research";
   version = "5.4.7.0";
@@ -30,33 +30,42 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    autoPatchelfHook
+    cmake
     pkg-config
-    wrapQtAppsHook
-    autoreconfHook
-    libtool
-    hexdump
-  ];
+  ] ++ lib.optionals withGui [ wrapQtAppsHook ];
 
-  buildInputs = [
-    qttools
-    qtbase
-    qrencode
-    libevent
-    libzip
-    openssl
-    boost
-    miniupnpc
-    curl
-  ];
+  buildInputs =
+    [
+      boost
+      curl
+      libzip
+      openssl
+      secp256k1
+    ]
+    ++ lib.optionals withGui [
+      qrencode
+      qtbase
+      qttools
+    ]
+    ++ lib.optionals withUpnp [ miniupnpc ];
 
-  configureFlags = [
-    "--with-gui=qt5"
-    "--with-qt-bindir=${qtbase.dev}/bin:${qttools.dev}/bin"
-    "--with-qrencode"
-    "--with-boost-libdir=${boost.out}/lib"
-  ];
+  cmakeFlags =
+    [ "-DENABLE_TESTS=OFF" ]
+    ++ lib.optionals (!withGui) [
+      "-DENABLE_GUI=OFF"
+      "-DENABLE_QRENCODE=OFF"
+    ]
+    ++ lib.optionals withGui [
+      "-DENABLE_GUI=ON"
+      "-DENABLE_QRENCODE=ON"
+    ]
+    ++ lib.optionals withUpnp [
+      "-DENABLE_UPNP=ON"
+      "-DDEFAULT_UPNP=ON"
+    ];
 
-  enableParallelBuilding = true;
+  patches = [ ./0001-fix-install-systemd.patch ];
 
   meta = with lib; {
     description = "A POS-based cryptocurrency that rewards users for participating on the BOINC network";
