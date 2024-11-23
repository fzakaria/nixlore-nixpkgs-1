From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeal: migrate to by-name
Date: Sat, 23 Nov 2024 02:42:45 +0000
Message-ID: <358295.patch.350e6fd38a71@nixpkgs.nixlore.dev>
In-Reply-To: <358295@nixpkgs.nixlore.dev>
References: <358295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358295/commits/350e6fd38a71bf83bc69ebf888128dc381d7157a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And merge the expressions in a convoluted data structure.
---
 pkgs/by-name/ze/zeal/make-zeal.nix       | 81 ++++++++++++++++++++++++
 pkgs/by-name/ze/zeal/package.nix         | 72 +++++++++++++++++++++
 pkgs/data/documentation/zeal/default.nix | 70 --------------------
 pkgs/top-level/all-packages.nix          |  7 +-
 4 files changed, 155 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/ze/zeal/make-zeal.nix
 create mode 100644 pkgs/by-name/ze/zeal/package.nix
 delete mode 100644 pkgs/data/documentation/zeal/default.nix

diff --git a/pkgs/by-name/ze/zeal/make-zeal.nix b/pkgs/by-name/ze/zeal/make-zeal.nix
new file mode 100644
index 000000000000..b8e761ee91f7
--- /dev/null
+++ b/pkgs/by-name/ze/zeal/make-zeal.nix
@@ -0,0 +1,81 @@
+{
+  pname,
+  version,
+  hash,
+  flavor,
+}:
+
+{
+  lib,
+  cmake,
+  extra-cmake-modules,
+  fetchFromGitHub,
+  httplib,
+  libXdmcp,
+  libarchive,
+  libpthreadstubs,
+  pkg-config,
+  qt5,
+  qt6,
+  stdenv,
+  xcbutilkeysyms,
+}:
+
+let
+  qt =
+    if flavor == "qt5" then
+      qt5
+    else if flavor == "qt6" then
+      qt6
+    else
+      throw "unknown flavor ${flavor}";
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "zealdocs";
+    repo = "zeal";
+    rev = "v${version}";
+    inherit hash;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    pkg-config
+    qt.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    httplib
+    libXdmcp
+    libarchive
+    libpthreadstubs
+    qt.qtbase
+    qt.qtimageformats
+    qt.qtwebengine
+    xcbutilkeysyms
+  ] ++ lib.optionals (flavor == "qt5") [ qt.qtx11extras ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ZEAL_RELEASE_BUILD" true)
+  ];
+
+  meta = {
+    description = "Simple offline API documentation browser";
+    longDescription = ''
+      Zeal is a simple offline API documentation browser inspired by Dash (macOS
+      app), available for Linux and Windows.
+    '';
+    homepage = "https://zealdocs.org/";
+    changelog = "https://github.com/zealdocs/zeal/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      AndersonTorres
+    ];
+    mainProgram = "zeal";
+    inherit (qt.qtbase.meta) platforms;
+  };
+}
diff --git a/pkgs/by-name/ze/zeal/package.nix b/pkgs/by-name/ze/zeal/package.nix
new file mode 100644
index 000000000000..d531e3c0d536
--- /dev/null
+++ b/pkgs/by-name/ze/zeal/package.nix
@@ -0,0 +1,72 @@
+args@{
+  lib,
+  cmake,
+  extra-cmake-modules,
+  fetchFromGitHub,
+  httplib,
+  libXdmcp,
+  libarchive,
+  libpthreadstubs,
+  pkg-config,
+  qt5,
+  qt6,
+  stdenv,
+  xcbutilkeysyms,
+}:
+let
+  zealData = {
+    pname = "zeal";
+    version = "0.7.2";
+    hash = "sha256-9tlo7+namWNWrWVQNqaOvtK4NQIdb0p8qvFrrbUamOo=";
+  };
+
+  mkZeal =
+    {
+      pname,
+      version,
+      hash,
+      flavor,
+    }:
+    args:
+    import ./make-zeal.nix {
+      inherit
+        pname
+        version
+        hash
+        flavor
+        ;
+    } args;
+
+  _qt5 =
+    mkZeal {
+      pname = zealData.pname + "-qt5";
+      inherit (zealData) version hash;
+      flavor = "qt5";
+    } args
+    // {
+      passthru = {
+        inherit flavors;
+      };
+    };
+
+  _qt6 =
+    mkZeal {
+      pname = zealData.pname + "-qt6";
+      inherit (zealData) version hash;
+      flavor = "qt6";
+    } args
+    // {
+      passthru = {
+        inherit flavors;
+      };
+    };
+
+  default = _qt5;
+
+  flavors = {
+    qt5 = _qt5;
+    qt6 = _qt6;
+    inherit default;
+  };
+in
+default
diff --git a/pkgs/data/documentation/zeal/default.nix b/pkgs/data/documentation/zeal/default.nix
deleted file mode 100644
index bb65f91ee1c3..000000000000
--- a/pkgs/data/documentation/zeal/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, extra-cmake-modules
-, pkg-config
-, httplib
-, qtbase
-, qtimageformats
-, qtwebengine
-, qtx11extras
-, libarchive
-, libXdmcp
-, libpthreadstubs
-, wrapQtAppsHook
-, xcbutilkeysyms
-}:
-
-let
-  isQt5 = lib.versions.major qtbase.version == "5";
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "zeal";
-  version = "0.7.2";
-
-  src = fetchFromGitHub {
-    owner = "zealdocs";
-    repo = "zeal";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-9tlo7+namWNWrWVQNqaOvtK4NQIdb0p8qvFrrbUamOo=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    httplib
-    libXdmcp
-    libarchive
-    libpthreadstubs
-    qtbase
-    qtimageformats
-    qtwebengine
-    xcbutilkeysyms
-  ]
-  ++ lib.optionals isQt5 [ qtx11extras ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "ZEAL_RELEASE_BUILD" true)
-  ];
-
-  meta = {
-    description = "Simple offline API documentation browser";
-    longDescription = ''
-      Zeal is a simple offline API documentation browser inspired by Dash (macOS
-      app), available for Linux and Windows.
-    '';
-    homepage = "https://zealdocs.org/";
-    changelog = "https://github.com/zealdocs/zeal/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ peterhoeg AndersonTorres ];
-    mainProgram = "zeal";
-    inherit (qtbase.meta) platforms;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e060ad0a3d77..55f8e782d2c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13282,11 +13282,8 @@ with pkgs;
     inherit (plasma5Packages) breeze-icons;
   };
 
-  zeal-qt5 = libsForQt5.callPackage ../data/documentation/zeal { };
-  zeal = zeal-qt5;
-  zeal-qt6 = qt6Packages.callPackage ../data/documentation/zeal {
-    qtx11extras = null; # Because it does not exist in qt6
-  };
+  zeal-qt5 = zeal.passthru.flavors.qt5;
+  zeal-qt6 = zeal.passthru.flavors.qt6;
 
   ### APPLICATIONS / GIS
 
