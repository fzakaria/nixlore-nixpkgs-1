From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] megasync: move to by-name
Date: Fri, 14 Mar 2025 09:18:22 +0000
Message-ID: <389764.patch.3c7780575155@nixpkgs.nixlore.dev>
In-Reply-To: <389764@nixpkgs.nixlore.dev>
References: <389764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389764/commits/3c778057515573a3202471c6fb0b3c751e7ec4ef
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/megasync/default.nix   | 140 ------------------
 .../megasync/dont-fetch-clang-format.patch    |  10 --
 .../megasync-fix-cmake-install-bindir.patch   |  12 --
 .../me/megasync/dont-fetch-clang-format.patch |  10 ++
 .../megasync-fix-cmake-install-bindir.patch   |  12 ++
 pkgs/by-name/me/megasync/package.nix          | 133 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 7 files changed, 155 insertions(+), 164 deletions(-)
 delete mode 100644 pkgs/applications/misc/megasync/default.nix
 delete mode 100644 pkgs/applications/misc/megasync/dont-fetch-clang-format.patch
 delete mode 100644 pkgs/applications/misc/megasync/megasync-fix-cmake-install-bindir.patch
 create mode 100644 pkgs/by-name/me/megasync/dont-fetch-clang-format.patch
 create mode 100644 pkgs/by-name/me/megasync/megasync-fix-cmake-install-bindir.patch
 create mode 100644 pkgs/by-name/me/megasync/package.nix

diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
deleted file mode 100644
index d04ef8ad66e7..000000000000
--- a/pkgs/applications/misc/megasync/default.nix
+++ /dev/null
@@ -1,140 +0,0 @@
-{
-  lib,
-  stdenv,
-  c-ares,
-  cmake,
-  cryptopp,
-  curl,
-  fetchFromGitHub,
-  fetchpatch,
-  ffmpeg,
-  hicolor-icon-theme,
-  icu,
-  libmediainfo,
-  libsodium,
-  libtool,
-  libuv,
-  libxcb,
-  libzen,
-  mkDerivation,
-  openssl,
-  pkg-config,
-  qtbase,
-  qtdeclarative,
-  qtgraphicaleffects,
-  qttools,
-  qtquickcontrols,
-  qtquickcontrols2,
-  qtsvg,
-  qtx11extras,
-  readline,
-  sqlite,
-  unzip,
-  wget,
-  xorg,
-  zlib,
-  qt5,
-}:
-mkDerivation rec {
-  pname = "megasync";
-  version = "5.7.1.0";
-
-  src = fetchFromGitHub rec {
-    owner = "meganz";
-    repo = "MEGAsync";
-    rev = "v${version}_Linux";
-    hash = "sha256-lbAI17CyHrppMnxQDV5g0IE+I7Y0DwU+h5MSFZclD2A=";
-    fetchSubmodules = false; # DesignTokensImporter cannot be fetched, see #1010 in github:meganz/megasync
-    leaveDotGit = true;
-    postFetch = ''
-      cd $out
-
-      git remote add origin $url
-      git fetch origin
-      git clean -fdx
-      git checkout ${rev}
-      git submodule update --init src/MEGASync/mega
-
-      rm -rf .git
-    ''; # Why so complicated, I just want a single submodule
-  };
-
-  nativeBuildInputs = [
-    cmake
-    libtool
-    pkg-config
-    qttools
-    unzip
-  ];
-  buildInputs = [
-    c-ares
-    cryptopp
-    curl
-    ffmpeg
-    hicolor-icon-theme
-    icu
-    libmediainfo
-    libsodium
-    libuv
-    libxcb
-    libzen
-    openssl
-    qtbase
-    qtdeclarative
-    qtgraphicaleffects
-    qtquickcontrols
-    qtquickcontrols2
-    qtsvg
-    qtx11extras
-    readline
-    sqlite
-    wget
-    zlib
-  ];
-
-  patches = [
-    (fetchpatch {
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/020-megasync-sdk-fix-cmake-dependencies-detection.patch?h=megasync&id=ff59780039697591e7e3a966db058b23bee0451c";
-      hash = "sha256-hQY6tMwiV3B6M6WiFdOESdhahAtuWjdoj2eI2mst/K8=";
-      extraPrefix = "src/MEGASync/mega/";
-      stripLen = true;
-    })
-    (fetchpatch {
-      url = "https://aur.archlinux.org/cgit/aur.git/plain/030-megasync-app-fix-cmake-dependencies-detection.patch?h=megasync&id=ff59780039697591e7e3a966db058b23bee0451c";
-      hash = "sha256-11XWctv1veUEguc9Xvz2hMYw26CaCwu6M4hyA+5r81U=";
-    })
-    ./megasync-fix-cmake-install-bindir.patch
-    ./dont-fetch-clang-format.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace cmake/modules/desktopapp_options.cmake --replace-fail "ENABLE_ISOLATED_GFX ON" "ENABLE_ISOLATED_GFX OFF"
-    for file in $(find src/ -type f \( -iname configure -o -iname \*.sh \) ); do
-      substituteInPlace "$file" --replace "/bin/bash" "${stdenv.shell}"
-    done
-  '';
-
-  dontUseQmakeConfigure = true;
-  enableParallelBuilding = true;
-
-  cmakeFlags = [
-    (lib.cmakeBool "USE_PDFIUM" false) # PDFIUM is not in nixpkgs
-    (lib.cmakeBool "USE_FREEIMAGE" false) # freeimage is insecure
-    (lib.cmakeBool "ENABLE_DESIGN_TOKENS_IMPORTER" false) # cannot be fetched
-  ];
-
-  preFixup = ''
-    qtWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ xorg.xrdb ]})
-  '';
-
-  meta = with lib; {
-    description = "Easy automated syncing between your computers and your MEGA Cloud Drive";
-    homepage = "https://mega.nz/";
-    license = licenses.unfree;
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/misc/megasync/dont-fetch-clang-format.patch b/pkgs/applications/misc/megasync/dont-fetch-clang-format.patch
deleted file mode 100644
index ae76fbdcf5e2..000000000000
--- a/pkgs/applications/misc/megasync/dont-fetch-clang-format.patch
+++ /dev/null
@@ -1,10 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index b04f57067..0f6e7b163 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -63,5 +63,3 @@ include(desktopapp_configuration)
- # Load the MEGA targets
- add_subdirectory(src)
- 
--include(get_clang_format)
--get_clang_format()
diff --git a/pkgs/applications/misc/megasync/megasync-fix-cmake-install-bindir.patch b/pkgs/applications/misc/megasync/megasync-fix-cmake-install-bindir.patch
deleted file mode 100644
index f1ddab95afbf..000000000000
--- a/pkgs/applications/misc/megasync/megasync-fix-cmake-install-bindir.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/cmake/modules/desktopapp_configuration.cmake b/cmake/modules/desktopapp_configuration.cmake
-index a14ac8669..e80c5e9f6 100644
---- a/cmake/modules/desktopapp_configuration.cmake
-+++ b/cmake/modules/desktopapp_configuration.cmake
-@@ -30,7 +30,6 @@ if(UNIX AND NOT APPLE)
-     #       Used for building packages: in which install dir is a path construction folder that will not be there in packages
- 
-     set(CMAKE_INSTALL_LIBDIR "opt/megasync/lib") # override default "lib" from GNUInstallDirs
--    set(CMAKE_INSTALL_BINDIR "usr/bin") # override default "bin" from GNUInstallDirs
- 
-     # Override CMAKE_INSTALL_PREFIX
-     if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT) # In consecutive runs it will always be undef/false
diff --git a/pkgs/by-name/me/megasync/dont-fetch-clang-format.patch b/pkgs/by-name/me/megasync/dont-fetch-clang-format.patch
new file mode 100644
index 000000000000..ae76fbdcf5e2
--- /dev/null
+++ b/pkgs/by-name/me/megasync/dont-fetch-clang-format.patch
@@ -0,0 +1,10 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index b04f57067..0f6e7b163 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -63,5 +63,3 @@ include(desktopapp_configuration)
+ # Load the MEGA targets
+ add_subdirectory(src)
+ 
+-include(get_clang_format)
+-get_clang_format()
diff --git a/pkgs/by-name/me/megasync/megasync-fix-cmake-install-bindir.patch b/pkgs/by-name/me/megasync/megasync-fix-cmake-install-bindir.patch
new file mode 100644
index 000000000000..f1ddab95afbf
--- /dev/null
+++ b/pkgs/by-name/me/megasync/megasync-fix-cmake-install-bindir.patch
@@ -0,0 +1,12 @@
+diff --git a/cmake/modules/desktopapp_configuration.cmake b/cmake/modules/desktopapp_configuration.cmake
+index a14ac8669..e80c5e9f6 100644
+--- a/cmake/modules/desktopapp_configuration.cmake
++++ b/cmake/modules/desktopapp_configuration.cmake
+@@ -30,7 +30,6 @@ if(UNIX AND NOT APPLE)
+     #       Used for building packages: in which install dir is a path construction folder that will not be there in packages
+ 
+     set(CMAKE_INSTALL_LIBDIR "opt/megasync/lib") # override default "lib" from GNUInstallDirs
+-    set(CMAKE_INSTALL_BINDIR "usr/bin") # override default "bin" from GNUInstallDirs
+ 
+     # Override CMAKE_INSTALL_PREFIX
+     if(CMAKE_INSTALL_PREFIX_INITIALIZED_TO_DEFAULT) # In consecutive runs it will always be undef/false
diff --git a/pkgs/by-name/me/megasync/package.nix b/pkgs/by-name/me/megasync/package.nix
new file mode 100644
index 000000000000..a38f3421f5d8
--- /dev/null
+++ b/pkgs/by-name/me/megasync/package.nix
@@ -0,0 +1,133 @@
+{
+  lib,
+  stdenv,
+  c-ares,
+  cmake,
+  cryptopp,
+  curl,
+  fetchFromGitHub,
+  fetchpatch,
+  ffmpeg,
+  hicolor-icon-theme,
+  icu,
+  libmediainfo,
+  libsodium,
+  libtool,
+  libuv,
+  libxcb,
+  libzen,
+  openssl,
+  pkg-config,
+  libsForQt5,
+  readline,
+  sqlite,
+  unzip,
+  wget,
+  xorg,
+  zlib,
+  qt5,
+}:
+stdenv.mkDerivation rec {
+  pname = "megasync";
+  version = "5.7.1.0";
+
+  src = fetchFromGitHub rec {
+    owner = "meganz";
+    repo = "MEGAsync";
+    rev = "v${version}_Linux";
+    hash = "sha256-lbAI17CyHrppMnxQDV5g0IE+I7Y0DwU+h5MSFZclD2A=";
+    fetchSubmodules = false; # DesignTokensImporter cannot be fetched, see #1010 in github:meganz/megasync
+    leaveDotGit = true;
+    postFetch = ''
+      cd $out
+
+      git remote add origin $url
+      git fetch origin
+      git clean -fdx
+      git checkout ${rev}
+      git submodule update --init src/MEGASync/mega
+
+      rm -rf .git
+    ''; # Why so complicated, I just want a single submodule
+  };
+
+  nativeBuildInputs = [
+    cmake
+    libtool
+    pkg-config
+    libsForQt5.qttools
+    unzip
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    c-ares
+    cryptopp
+    curl
+    ffmpeg
+    hicolor-icon-theme
+    icu
+    libmediainfo
+    libsodium
+    libuv
+    libxcb
+    libzen
+    openssl
+    libsForQt5.qtbase
+    libsForQt5.qtdeclarative
+    libsForQt5.qtgraphicaleffects
+    libsForQt5.qtquickcontrols
+    libsForQt5.qtquickcontrols2
+    libsForQt5.qtsvg
+    libsForQt5.qtx11extras
+    readline
+    sqlite
+    wget
+    zlib
+  ];
+
+  patches = [
+    (fetchpatch {
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/020-megasync-sdk-fix-cmake-dependencies-detection.patch?h=megasync&id=ff59780039697591e7e3a966db058b23bee0451c";
+      hash = "sha256-hQY6tMwiV3B6M6WiFdOESdhahAtuWjdoj2eI2mst/K8=";
+      extraPrefix = "src/MEGASync/mega/";
+      stripLen = true;
+    })
+    (fetchpatch {
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/030-megasync-app-fix-cmake-dependencies-detection.patch?h=megasync&id=ff59780039697591e7e3a966db058b23bee0451c";
+      hash = "sha256-11XWctv1veUEguc9Xvz2hMYw26CaCwu6M4hyA+5r81U=";
+    })
+    ./megasync-fix-cmake-install-bindir.patch
+    ./dont-fetch-clang-format.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace cmake/modules/desktopapp_options.cmake --replace-fail "ENABLE_ISOLATED_GFX ON" "ENABLE_ISOLATED_GFX OFF"
+    for file in $(find src/ -type f \( -iname configure -o -iname \*.sh \) ); do
+      substituteInPlace "$file" --replace "/bin/bash" "${stdenv.shell}"
+    done
+  '';
+
+  dontUseQmakeConfigure = true;
+  enableParallelBuilding = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "USE_PDFIUM" false) # PDFIUM is not in nixpkgs
+    (lib.cmakeBool "USE_FREEIMAGE" false) # freeimage is insecure
+    (lib.cmakeBool "ENABLE_DESIGN_TOKENS_IMPORTER" false) # cannot be fetched
+  ];
+
+  preFixup = ''
+    qtWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ xorg.xrdb ]})
+  '';
+
+  meta = with lib; {
+    description = "Easy automated syncing between your computers and your MEGA Cloud Drive";
+    homepage = "https://mega.nz/";
+    license = licenses.unfree;
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b1c49f932c3..365021f22862 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2445,8 +2445,6 @@ with pkgs;
 
   materialx = with python3Packages; toPythonApplication materialx;
 
-  megasync = libsForQt5.callPackage ../applications/misc/megasync { };
-
   # while building documentation meson may want to run binaries for host
   # which needs an emulator
   # example of an error which this fixes
