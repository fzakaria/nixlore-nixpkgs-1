From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] podofo_0_9: rename attr and alias, adopt, top-level, remove 'with lib', switch source from sourceforge to github, remove unused dep expat
Date: Sun, 01 Jun 2025 01:13:47 +0000
Message-ID: <412792.patch.d9e684a371df@nixpkgs.nixlore.dev>
In-Reply-To: <412792@nixpkgs.nixlore.dev>
References: <412792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412792/commits/d9e684a371df7caaf6437f22e1cf0c6da4092eaa
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre/package.nix           |  2 +-
 pkgs/by-name/po/podofo_0_9/package.nix        | 79 +++++++++++++++++++
 pkgs/development/libraries/podofo/default.nix | 76 ------------------
 pkgs/top-level/all-packages.nix               |  3 +-
 4 files changed, 81 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/by-name/po/podofo_0_9/package.nix
 delete mode 100644 pkgs/development/libraries/podofo/default.nix

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 52c1d0061ed8..0f2b25262a63 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -157,7 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
     export FC_INC_DIR=${fontconfig.dev}/include/fontconfig
     export FC_LIB_DIR=${fontconfig.lib}/lib
     export PODOFO_INC_DIR=${podofo.dev}/include/podofo
-    export PODOFO_LIB_DIR=${podofo.lib}/lib
+    export PODOFO_LIB_DIR=${podofo}/lib
     export XDG_DATA_HOME=$out/share
     export XDG_UTILS_INSTALL_MODE="user"
     export PIPER_TTS_DIR=${piper-tts}/bin
diff --git a/pkgs/by-name/po/podofo_0_9/package.nix b/pkgs/by-name/po/podofo_0_9/package.nix
new file mode 100644
index 000000000000..1d7bf196678c
--- /dev/null
+++ b/pkgs/by-name/po/podofo_0_9/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  zlib,
+  freetype,
+  libjpeg,
+  libtiff,
+  fontconfig,
+  openssl,
+  libpng,
+  lua5,
+  pkg-config,
+  libidn,
+}:
+
+stdenv.mkDerivation rec {
+  version = "0.9.8";
+  pname = "podofo";
+
+  src = fetchFromGitHub {
+    owner = "podofo";
+    repo = "podofo";
+    rev = version;
+    hash = "sha256-VGsACeCC8xKC1n/ackT576ZU3ZR1LAw8H0l/Q9cH27s=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    zlib
+    freetype
+    libjpeg
+    libtiff
+    fontconfig
+    openssl
+    libpng
+    libidn
+    lua5
+  ];
+
+  cmakeFlags = [
+    "-DPODOFO_BUILD_SHARED=ON"
+    "-DPODOFO_BUILD_STATIC=OFF"
+    "-DCMAKE_BUILD_WITH_INSTALL_NAME_DIR=ON"
+  ];
+
+  postPatch = ''
+    # Use GNU directories to fix multiple outputs
+    failNoMatches='t yes; b no; :yes h; :no p; $ {x; /./{x;q}; q1}'
+    sed -ni src/podofo/CMakeLists.txt \
+        -e 's/LIBDIRNAME/CMAKE_INSTALL_LIBDIR/' -e "$failNoMatches"
+    sed -ni src/podofo/libpodofo.pc.in \
+        -e 's/^libdir=.*/libdir=@CMAKE_INSTALL_LIBDIR@/' -e "$failNoMatches"
+  '';
+
+  meta = {
+    homepage = "https://podofo.sourceforge.net";
+    description = "Library to work with the PDF file format";
+    platforms = lib.platforms.all;
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    maintainers = with lib.maintainers; [
+      kuflierl
+    ];
+  };
+}
diff --git a/pkgs/development/libraries/podofo/default.nix b/pkgs/development/libraries/podofo/default.nix
deleted file mode 100644
index c49c31be8822..000000000000
--- a/pkgs/development/libraries/podofo/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  zlib,
-  freetype,
-  libjpeg,
-  libtiff,
-  fontconfig,
-  openssl,
-  libpng,
-  lua5,
-  pkg-config,
-  libidn,
-  expat,
-}:
-
-stdenv.mkDerivation rec {
-  version = "0.9.8";
-  pname = "podofo";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/podofo/${pname}-${version}.tar.gz";
-    sha256 = "sha256-XeYH4V8ZK4rZBzgwB1nYjeoPXM3OO/AASKDJMrxkUVQ=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-    "lib"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    zlib
-    freetype
-    libjpeg
-    libtiff
-    fontconfig
-    openssl
-    libpng
-    libidn
-    expat
-    lua5
-  ];
-
-  cmakeFlags = [
-    "-DPODOFO_BUILD_SHARED=ON"
-    "-DPODOFO_BUILD_STATIC=OFF"
-    "-DCMAKE_BUILD_WITH_INSTALL_NAME_DIR=ON"
-  ];
-
-  postPatch = ''
-    # Use GNU directories to fix multiple outputs
-    failNoMatches='t yes; b no; :yes h; :no p; $ {x; /./{x;q}; q1}'
-    sed -ni src/podofo/CMakeLists.txt \
-        -e 's/LIBDIRNAME/CMAKE_INSTALL_LIBDIR/' -e "$failNoMatches"
-    sed -ni src/podofo/libpodofo.pc.in \
-        -e 's/^libdir=.*/libdir=@CMAKE_INSTALL_LIBDIR@/' -e "$failNoMatches"
-  '';
-
-  meta = with lib; {
-    homepage = "https://podofo.sourceforge.net";
-    description = "Library to work with the PDF file format";
-    platforms = platforms.all;
-    license = with licenses; [
-      gpl2Plus
-      lgpl2Plus
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bf24872632db..bf64a3e6cbb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9291,9 +9291,8 @@ with pkgs;
 
   place-cursor-at = haskell.lib.compose.justStaticExecutables haskellPackages.place-cursor-at;
 
-  podofo = callPackage ../development/libraries/podofo { };
-
   podofo010 = callPackage ../development/libraries/podofo/0.10.x.nix { };
+  podofo = podofo_0_9;
 
   poppler = callPackage ../development/libraries/poppler { lcms = lcms2; };
 
