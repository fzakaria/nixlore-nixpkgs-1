From: "Sergey Vinokurov" <serg.foo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtorrent-rasterbar-1_2_x: 1.2.11 -> 1.2.19
Date: Sat, 26 Oct 2024 09:56:05 +0000
Message-ID: <351401.patch.0f46acccf0cb@nixpkgs.nixlore.dev>
In-Reply-To: <351401@nixpkgs.nixlore.dev>
References: <351401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351401/commits/0f46acccf0cb63963d212cd4e089d7f9bba9412f
X-GitHub-Login: sergv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update build for newer build system that depends on boost-build and
still uses AFAIU mostly deprecated as of now Python’s setup.py
---
 .../li/libtorrent-rasterbar-1_2_x/package.nix | 41 +++++++++++++++----
 1 file changed, 33 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
index f5b388ea6270..9bc236b5ec3c 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix
@@ -1,13 +1,26 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, automake, autoconf
-, zlib, boost, openssl, libtool, python311, libiconv, ncurses, darwin
+{ lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook
+, zlib, boost, openssl, python311, libiconv, ncurses, darwin
+, boost-build
 }:
 
 let
-  version = "1.2.11";
+  version = "1.2.19";
 
   # Make sure we override python, so the correct version is chosen
   # for the bindings, if overridden
-  boostPython = boost.override { enablePython = true; python = python311; };
+  boostPython = boost.override (_: {
+    enablePython = true;
+    python = python311;
+    enableStatic = true;
+    enableShared = false;
+    enableSingleThreaded = false;
+    enableMultiThreaded = true;
+    # So that libraries will be named like 'libboost_system.a' instead
+    # of 'libboost_system-x64.a'.
+    taggedLayout = false;
+  });
+
+  opensslStatic = openssl.override (_: { static = true; });
 
 in stdenv.mkDerivation {
   pname = "libtorrent-rasterbar";
@@ -17,17 +30,29 @@ in stdenv.mkDerivation {
     owner = "arvidn";
     repo = "libtorrent";
     rev = "v${version}";
-    hash = "sha256-KxyJmG7PdOjGPe18Dd3nzKI5X7B0MovWN8vq7llFFRc=";
+    hash = "sha256-HkpaOCBL+0Kc7M9DmnW2dUGC+b60a7n5n3i1SyRfkb4=";
   };
 
   enableParallelBuilding = true;
 
-  nativeBuildInputs = [ automake autoconf libtool pkg-config ];
+  nativeBuildInputs = [
+    autoreconfHook
+    boost-build
+    pkg-config
+    python311.pkgs.setuptools
+  ];
 
-  buildInputs = [ boostPython openssl zlib python311 libiconv ncurses ]
+  buildInputs = [ boostPython opensslStatic zlib python311 libiconv ncurses ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
 
-  preConfigure = "./autotool.sh";
+  preAutoreconf = ''
+    mkdir -p build-aux
+    cp m4/config.rpath build-aux
+  '';
+
+  preConfigure = ''
+    configureFlagsArray+=('PYTHON_INSTALL_PARAMS=--prefix=$(DESTDIR)$(prefix) --single-version-externally-managed --record=installed-files.txt')
+  '';
 
   postInstall = ''
     moveToOutput "include" "$dev"
