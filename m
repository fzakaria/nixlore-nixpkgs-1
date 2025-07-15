From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] punes: migrate to by-name
Date: Tue, 15 Jul 2025 13:44:56 +0000
Message-ID: <425429.patch.b5fda38b50f6@nixpkgs.nixlore.dev>
In-Reply-To: <425429@nixpkgs.nixlore.dev>
References: <425429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425429/commits/b5fda38b50f6428edc0b0f9a48da9083fbc5a628
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

punes: create overrides
---
 pkgs/applications/emulators/punes/default.nix | 93 -----------------
 pkgs/by-name/pu/punes-qt6/package.nix         |  7 ++
 pkgs/by-name/pu/punes/package.nix             | 99 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 -
 4 files changed, 106 insertions(+), 97 deletions(-)
 delete mode 100644 pkgs/applications/emulators/punes/default.nix
 create mode 100644 pkgs/by-name/pu/punes-qt6/package.nix
 create mode 100644 pkgs/by-name/pu/punes/package.nix

diff --git a/pkgs/applications/emulators/punes/default.nix b/pkgs/applications/emulators/punes/default.nix
deleted file mode 100644
index 1267a40b4b26..000000000000
--- a/pkgs/applications/emulators/punes/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  gitUpdater,
-  cmake,
-  pkg-config,
-  ffmpeg,
-  libGLU,
-  alsa-lib,
-  libX11,
-  libXrandr,
-  sndio,
-  qtbase,
-  qtsvg,
-  qttools,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "punes";
-  version = "0.111";
-
-  src = fetchFromGitHub {
-    owner = "punesemu";
-    repo = "puNES";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-TIXjYkInWV3yVnvXrdHcmeWYeps5TcvkG2Xjg4roIds=";
-  };
-
-  patches = [
-    # Fix FTBFS with Qt 6.7.1
-    # Remove when version > 0.111
-    (fetchpatch {
-      name = "0001-punes-Fix-compatibility-with-Qt-6.7.1.patch";
-      url = "https://github.com/punesemu/puNES/commit/6e51b1a6107ad3de97edd40ae4ec2d41b32d804f.patch";
-      hash = "sha256-xRalKIOb1qWgqJsFLcm7uUOblEfHDYbkukmcr4/+4Qc=";
-    })
-
-    # Fix FTBFS with Qt 6.9
-    # Remove when version > 0.111
-    (fetchpatch {
-      name = "0002-punes-Updated-code-for-Qt-6.9.0-compatibility.patch";
-      url = "https://github.com/punesemu/puNES/commit/ff906e0a79eeac9a2d16783e0accf65748bb275e.patch";
-      hash = "sha256-+s7AdaUBgCseQs6Mxat/cDmQ77s6K6J0fUfyihP82jM=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    ffmpeg
-    libGLU
-    qtbase
-    qtsvg
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-lib
-    libX11
-    libXrandr
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isBSD [
-    sndio
-  ];
-
-  cmakeFlags = [
-    "-DENABLE_GIT_INFO=OFF"
-    "-DENABLE_RELEASE=ON"
-    "-DENABLE_FFMPEG=ON"
-    "-DENABLE_OPENGL=ON"
-    "-DENABLE_QT6_LIBS=${if lib.versionAtLeast qtbase.version "6.0" then "ON" else "OFF"}"
-  ];
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-  };
-
-  meta = with lib; {
-    description = "Qt-based Nintendo Entertainment System emulator and NSF/NSFe Music Player";
-    mainProgram = "punes";
-    homepage = "https://github.com/punesemu/puNES";
-    changelog = "https://github.com/punesemu/puNES/blob/v${finalAttrs.version}/ChangeLog";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ OPNA2608 ];
-    platforms = with platforms; linux ++ freebsd ++ openbsd ++ windows;
-  };
-})
diff --git a/pkgs/by-name/pu/punes-qt6/package.nix b/pkgs/by-name/pu/punes-qt6/package.nix
new file mode 100644
index 000000000000..8b89e6951278
--- /dev/null
+++ b/pkgs/by-name/pu/punes-qt6/package.nix
@@ -0,0 +1,7 @@
+{
+  punes,
+}:
+
+punes.override {
+  withQt6 = true;
+}
diff --git a/pkgs/by-name/pu/punes/package.nix b/pkgs/by-name/pu/punes/package.nix
new file mode 100644
index 000000000000..02b06b13a3c9
--- /dev/null
+++ b/pkgs/by-name/pu/punes/package.nix
@@ -0,0 +1,99 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  gitUpdater,
+  cmake,
+  pkg-config,
+  ffmpeg,
+  libGLU,
+  alsa-lib,
+  libX11,
+  libXrandr,
+  sndio,
+  libsForQt5,
+  qt6Packages,
+  withQt6 ? false,
+}:
+
+let
+  qtPackages = if withQt6 then qt6Packages else libsForQt5;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "punes";
+  version = "0.111";
+
+  src = fetchFromGitHub {
+    owner = "punesemu";
+    repo = "puNES";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TIXjYkInWV3yVnvXrdHcmeWYeps5TcvkG2Xjg4roIds=";
+  };
+
+  patches = [
+    # Fix FTBFS with Qt 6.7.1
+    # Remove when version > 0.111
+    (fetchpatch {
+      name = "0001-punes-Fix-compatibility-with-Qt-6.7.1.patch";
+      url = "https://github.com/punesemu/puNES/commit/6e51b1a6107ad3de97edd40ae4ec2d41b32d804f.patch";
+      hash = "sha256-xRalKIOb1qWgqJsFLcm7uUOblEfHDYbkukmcr4/+4Qc=";
+    })
+
+    # Fix FTBFS with Qt 6.9
+    # Remove when version > 0.111
+    (fetchpatch {
+      name = "0002-punes-Updated-code-for-Qt-6.9.0-compatibility.patch";
+      url = "https://github.com/punesemu/puNES/commit/ff906e0a79eeac9a2d16783e0accf65748bb275e.patch";
+      hash = "sha256-+s7AdaUBgCseQs6Mxat/cDmQ77s6K6J0fUfyihP82jM=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ (with qtPackages; [
+    qttools
+    wrapQtAppsHook
+  ]);
+
+  buildInputs = [
+    ffmpeg
+    libGLU
+  ]
+  ++ (with qtPackages; [
+    qtbase
+    qtsvg
+  ])
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    libX11
+    libXrandr
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isBSD [
+    sndio
+  ];
+
+  cmakeFlags = [
+    "-DENABLE_GIT_INFO=OFF"
+    "-DENABLE_RELEASE=ON"
+    "-DENABLE_FFMPEG=ON"
+    "-DENABLE_OPENGL=ON"
+    (lib.strings.cmakeBool "ENABLE_QT6_LIBS" withQt6)
+  ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Qt-based Nintendo Entertainment System emulator and NSF/NSFe Music Player";
+    mainProgram = "punes";
+    homepage = "https://github.com/punesemu/puNES";
+    changelog = "https://github.com/punesemu/puNES/blob/v${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+    platforms = with lib.platforms; linux ++ freebsd ++ openbsd ++ windows;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f4de0910ec4..0c545341a794 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1424,10 +1424,6 @@ with pkgs;
     in
     ppsspp.override argset;
 
-  punes = libsForQt5.callPackage ../applications/emulators/punes { };
-
-  punes-qt6 = qt6Packages.callPackage ../applications/emulators/punes { };
-
   py65 = with python3.pkgs; toPythonApplication py65;
 
   rmg-wayland = callPackage ../by-name/rm/rmg/package.nix {
