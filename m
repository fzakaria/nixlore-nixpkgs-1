From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gd: move to pkgs/by-name
Date: Fri, 10 Jan 2025 16:38:15 +0000
Message-ID: <372701.patch.b17f43c5d536@nixpkgs.nixlore.dev>
In-Reply-To: <372701@nixpkgs.nixlore.dev>
References: <372701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372701/commits/b17f43c5d536a3f008d2f8f63b31aa39cbb65dbc
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/by-name/gd/gd/package.nix            | 86 +++++++++++++++++++++++
 pkgs/development/libraries/gd/default.nix | 86 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 86 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/by-name/gd/gd/package.nix
 delete mode 100644 pkgs/development/libraries/gd/default.nix

diff --git a/pkgs/by-name/gd/gd/package.nix b/pkgs/by-name/gd/gd/package.nix
new file mode 100644
index 000000000000..cadb226b1190
--- /dev/null
+++ b/pkgs/by-name/gd/gd/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  autoconf,
+  automake,
+  pkg-config,
+  zlib,
+  libpng,
+  libjpeg,
+  libwebp,
+  libtiff,
+  withXorg ? true,
+  libXpm,
+  libavif,
+  fontconfig,
+  freetype,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gd";
+  version = "2.3.3";
+
+  src = fetchurl {
+    url = "https://github.com/libgd/libgd/releases/download/${pname}-${version}/libgd-${version}.tar.xz";
+    sha256 = "0qas3q9xz3wgw06dm2fj0i189rain6n60z1vyq50d5h7wbn25s1z";
+  };
+
+  patches = [
+    (fetchpatch {
+      # included in > 2.3.3
+      name = "restore-GD_FLIP.patch";
+      url = "https://github.com/libgd/libgd/commit/f4bc1f5c26925548662946ed7cfa473c190a104a.diff";
+      sha256 = "XRXR3NOkbEub3Nybaco2duQk0n8vxif5mTl2AUacn9w=";
+    })
+  ];
+
+  hardeningDisable = [ "format" ];
+
+  configureFlags =
+    [
+      "--enable-gd-formats"
+    ]
+    # -pthread gets passed to clang, causing warnings
+    ++ lib.optional stdenv.hostPlatform.isDarwin "--enable-werror=no";
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      zlib
+      freetype
+      libpng
+      libjpeg
+      libwebp
+      libtiff
+      libavif
+    ]
+    ++ lib.optionals withXorg [
+      fontconfig
+      libXpm
+    ];
+
+  outputs = [
+    "bin"
+    "dev"
+    "out"
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = false; # fails 2 tests
+
+  meta = with lib; {
+    homepage = "https://libgd.github.io/";
+    description = "Dynamic image creation library";
+    license = licenses.free; # some custom license
+    platforms = platforms.unix;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
deleted file mode 100644
index cadb226b1190..000000000000
--- a/pkgs/development/libraries/gd/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  autoconf,
-  automake,
-  pkg-config,
-  zlib,
-  libpng,
-  libjpeg,
-  libwebp,
-  libtiff,
-  withXorg ? true,
-  libXpm,
-  libavif,
-  fontconfig,
-  freetype,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gd";
-  version = "2.3.3";
-
-  src = fetchurl {
-    url = "https://github.com/libgd/libgd/releases/download/${pname}-${version}/libgd-${version}.tar.xz";
-    sha256 = "0qas3q9xz3wgw06dm2fj0i189rain6n60z1vyq50d5h7wbn25s1z";
-  };
-
-  patches = [
-    (fetchpatch {
-      # included in > 2.3.3
-      name = "restore-GD_FLIP.patch";
-      url = "https://github.com/libgd/libgd/commit/f4bc1f5c26925548662946ed7cfa473c190a104a.diff";
-      sha256 = "XRXR3NOkbEub3Nybaco2duQk0n8vxif5mTl2AUacn9w=";
-    })
-  ];
-
-  hardeningDisable = [ "format" ];
-
-  configureFlags =
-    [
-      "--enable-gd-formats"
-    ]
-    # -pthread gets passed to clang, causing warnings
-    ++ lib.optional stdenv.hostPlatform.isDarwin "--enable-werror=no";
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    pkg-config
-  ];
-
-  buildInputs =
-    [
-      zlib
-      freetype
-      libpng
-      libjpeg
-      libwebp
-      libtiff
-      libavif
-    ]
-    ++ lib.optionals withXorg [
-      fontconfig
-      libXpm
-    ];
-
-  outputs = [
-    "bin"
-    "dev"
-    "out"
-  ];
-
-  enableParallelBuilding = true;
-
-  doCheck = false; # fails 2 tests
-
-  meta = with lib; {
-    homepage = "https://libgd.github.io/";
-    description = "Dynamic image creation library";
-    license = licenses.free; # some custom license
-    platforms = platforms.unix;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 184e4494c9ee..a34c28b2b125 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8981,8 +8981,6 @@ with pkgs;
 
   gettext = callPackage ../development/libraries/gettext { };
 
-  gd = callPackage ../development/libraries/gd { };
-
   gdal = callPackage ../development/libraries/gdal { };
 
   gdalMinimal = callPackage ../development/libraries/gdal {
