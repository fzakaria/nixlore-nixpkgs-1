From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] sfml: move to by-name
Date: Thu, 16 May 2024 09:02:58 +0000
Message-ID: <312161.patch.8fd5b41eb5d1@nixpkgs.nixlore.dev>
In-Reply-To: <312161@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161/commits/8fd5b41eb5d11eef153a8486ff4f63ea69599bd9
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sfml/package.nix            | 80 +++++++++++++++++++++
 pkgs/development/libraries/sfml/default.nix | 80 ---------------------
 pkgs/top-level/all-packages.nix             |  3 -
 3 files changed, 80 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/by-name/sf/sfml/package.nix
 delete mode 100644 pkgs/development/libraries/sfml/default.nix

diff --git a/pkgs/by-name/sf/sfml/package.nix b/pkgs/by-name/sf/sfml/package.nix
new file mode 100644
index 000000000000..24fd39a5b54e
--- /dev/null
+++ b/pkgs/by-name/sf/sfml/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libX11,
+  freetype,
+  libjpeg,
+  openal,
+  flac,
+  libvorbis,
+  glew,
+  libXrandr,
+  libXrender,
+  udev,
+  xcbutilimage,
+  darwin,
+  libXcursor,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sfml";
+  version = "2.6.1";
+
+  src = fetchFromGitHub {
+    owner = "SFML";
+    repo = "SFML";
+    rev = finalAttrs.version;
+    hash = "sha256-R+ULgaKSPadcPNW4D2/jlxMKHc1L9e4FprgqLRuyZk4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs =
+    [
+      freetype
+      libjpeg
+      openal
+      flac
+      libvorbis
+      glew
+    ]
+    ++ lib.optional stdenv.hostPlatform.isLinux udev
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      libX11
+      libXrandr
+      libXrender
+      xcbutilimage
+      libXcursor
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin (
+      with darwin.apple_sdk.frameworks;
+      [
+        IOKit
+        Foundation
+        AppKit
+        OpenAL
+      ]
+    );
+
+  cmakeFlags = [
+    "-DSFML_INSTALL_PKGCONFIG_FILES=yes"
+    "-DSFML_MISC_INSTALL_PREFIX=share/SFML"
+    "-DSFML_BUILD_FRAMEWORKS=no"
+    "-DSFML_USE_SYSTEM_DEPS=yes"
+    "-DSFML_PKGCONFIG_INSTALL_PREFIX=share/pkgconfig"
+  ];
+
+  meta = {
+    homepage = "https://www.sfml-dev.org/";
+    description = "Simple and fast multimedia library";
+    longDescription = ''
+      SFML is a simple, fast, cross-platform and object-oriented multimedia API.
+      It provides access to windowing, graphics, audio and network.
+      It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
+    '';
+    license = lib.licenses.zlib;
+    maintainers = with lib.maintainers; [ astsmtl ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/sfml/default.nix b/pkgs/development/libraries/sfml/default.nix
deleted file mode 100644
index 63357482fd4f..000000000000
--- a/pkgs/development/libraries/sfml/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  libX11,
-  freetype,
-  libjpeg,
-  openal,
-  flac,
-  libvorbis,
-  glew,
-  libXrandr,
-  libXrender,
-  udev,
-  xcbutilimage,
-  IOKit,
-  Foundation,
-  AppKit,
-  OpenAL,
-  libXcursor,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sfml";
-  version = "2.6.1";
-
-  src = fetchFromGitHub {
-    owner = "SFML";
-    repo = "SFML";
-    rev = finalAttrs.version;
-    hash = "sha256-R+ULgaKSPadcPNW4D2/jlxMKHc1L9e4FprgqLRuyZk4=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs =
-    [
-      freetype
-      libjpeg
-      openal
-      flac
-      libvorbis
-      glew
-    ]
-    ++ lib.optional stdenv.hostPlatform.isLinux udev
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      libX11
-      libXrandr
-      libXrender
-      xcbutilimage
-      libXcursor
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      IOKit
-      Foundation
-      AppKit
-      OpenAL
-    ];
-
-  cmakeFlags = [
-    "-DSFML_INSTALL_PKGCONFIG_FILES=yes"
-    "-DSFML_MISC_INSTALL_PREFIX=share/SFML"
-    "-DSFML_BUILD_FRAMEWORKS=no"
-    "-DSFML_USE_SYSTEM_DEPS=yes"
-    "-DSFML_PKGCONFIG_INSTALL_PREFIX=share/pkgconfig"
-  ];
-
-  meta = {
-    homepage = "https://www.sfml-dev.org/";
-    description = "Simple and fast multimedia library";
-    longDescription = ''
-      SFML is a simple, fast, cross-platform and object-oriented multimedia API.
-      It provides access to windowing, graphics, audio and network.
-      It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
-    '';
-    license = lib.licenses.zlib;
-    maintainers = with lib.maintainers; [ astsmtl ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b15df4f0cfde..1fabfc2ffb32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22948,9 +22948,6 @@ with pkgs;
 
   simpleitk = callPackage ../development/libraries/simpleitk { lua = lua5_4; };
 
-  sfml = callPackage ../development/libraries/sfml {
-    inherit (darwin.apple_sdk.frameworks) IOKit Foundation AppKit OpenAL;
-  };
   csfml = callPackage ../development/libraries/csfml { };
 
   sharness = callPackage ../development/libraries/sharness { };
