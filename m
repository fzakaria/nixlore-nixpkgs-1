From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openslide: 3.4.1 -> 4.0.0
Date: Thu, 24 Oct 2024 03:18:57 +0000
Message-ID: <350830.patch.246ad67e6654@nixpkgs.nixlore.dev>
In-Reply-To: <350830@nixpkgs.nixlore.dev>
References: <350830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350830/commits/246ad67e665487a17e654751aedb74165cb1a951
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/openslide/default.nix           | 32 ++++++++++++-------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/openslide/default.nix b/pkgs/development/libraries/openslide/default.nix
index 73345e6c51ae..799896f50f8f 100644
--- a/pkgs/development/libraries/openslide/default.nix
+++ b/pkgs/development/libraries/openslide/default.nix
@@ -2,11 +2,14 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  autoreconfHook,
+  meson,
+  ninja,
   pkg-config,
   cairo,
+  doxygen,
   glib,
   gdk-pixbuf,
+  libdicom,
   libjpeg,
   libpng,
   libtiff,
@@ -14,23 +17,32 @@
   openjpeg,
   sqlite,
   zlib,
+  zstd,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "openslide";
-  version = "3.4.1";
+  version = "4.0.0";
 
   src = fetchFromGitHub {
     owner = "openslide";
     repo = "openslide";
-    rev = "v${version}";
-    sha256 = "1g4hhjr4cbx754cwi9wl84k33bkg232w8ajic7aqhzm8x182hszp";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-9LvQ7FG/0E0WpFyIUyrL4Fvn60iYWejjbgdKHMVOFdI=";
   };
 
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    doxygen
+  ];
+
   buildInputs = [
     cairo
     glib
     gdk-pixbuf
+    libdicom
     libjpeg
     libpng
     libtiff
@@ -38,18 +50,16 @@ stdenv.mkDerivation rec {
     openjpeg
     sqlite
     zlib
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
+    zstd
   ];
 
   meta = with lib; {
     homepage = "https://openslide.org";
     description = "C library that provides a simple interface to read whole-slide images";
     license = licenses.lgpl21;
+    changelog = "https://github.com/openslide/openslide/releases/tag/v${finalAttrs.version}";
     platforms = platforms.unix;
     maintainers = with maintainers; [ lromor ];
+    mainProgram = "slidetool";
   };
-}
+})
