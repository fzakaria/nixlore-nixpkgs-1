From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] merkaartor: migrate to by-name
Date: Sun, 08 Sep 2024 20:59:45 +0000
Message-ID: <340598.patch.f538320efa76@nixpkgs.nixlore.dev>
In-Reply-To: <340598@nixpkgs.nixlore.dev>
References: <340598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340598/commits/f538320efa76ed85ae6c043114e866ca9403f0dc
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/merkaartor/default.nix | 63 -------------------
 pkgs/by-name/me/merkaartor/package.nix        | 59 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 59 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/misc/merkaartor/default.nix
 create mode 100644 pkgs/by-name/me/merkaartor/package.nix

diff --git a/pkgs/applications/misc/merkaartor/default.nix b/pkgs/applications/misc/merkaartor/default.nix
deleted file mode 100644
index 5d157382240e..000000000000
--- a/pkgs/applications/misc/merkaartor/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, qttools
-, wrapQtAppsHook
-, gdal
-, proj
-, protobuf
-, qtnetworkauth
-, qtsvg
-, qtwebengine
-, withGeoimage ? true, exiv2
-, withGpsdlib ? (!stdenv.isDarwin), gpsd
-, withLibproxy ? false, libproxy
-, withZbar ? false, zbar
-}:
-
-stdenv.mkDerivation rec {
-  pname = "merkaartor";
-  version = "0.20.0";
-
-  src = fetchFromGitHub {
-    owner = "openstreetmap";
-    repo = "merkaartor";
-    rev = version;
-    hash = "sha256-oxLGhIE1qJ9+GOztD1HvrLGRGVO3gyy7Rc6CyzKTFec=";
-  };
-
-  nativeBuildInputs = [ cmake pkg-config qttools wrapQtAppsHook ];
-
-  buildInputs = [ gdal proj protobuf qtnetworkauth qtsvg qtwebengine ]
-    ++ lib.optional withGeoimage exiv2
-    ++ lib.optional withGpsdlib gpsd
-    ++ lib.optional withLibproxy libproxy
-    ++ lib.optional withZbar zbar;
-
-  cmakeFlags = [
-    (lib.cmakeBool "GEOIMAGE" withGeoimage)
-    (lib.cmakeBool "GPSD" withGpsdlib)
-    (lib.cmakeBool "LIBPROXY" withLibproxy)
-    (lib.cmakeBool "WEBENGINE" true)
-    (lib.cmakeBool "ZBAR" withZbar)
-  ];
-
-  postInstall = lib.optionalString stdenv.isDarwin ''
-    mkdir -p $out/{Applications,bin}
-    mv $out/merkaartor.app $out/Applications
-    # Prevent wrapping, otherwise plugins will not be loaded
-    chmod -x $out/Applications/merkaartor.app/Contents/plugins/background/*.dylib
-    makeWrapper $out/{Applications/merkaartor.app/Contents/MacOS,bin}/merkaartor
-  '';
-
-  meta = {
-    description = "OpenStreetMap editor";
-    homepage = "http://merkaartor.be/";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "merkaartor";
-    maintainers = with lib.maintainers; [ sikmir ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/me/merkaartor/package.nix b/pkgs/by-name/me/merkaartor/package.nix
new file mode 100644
index 000000000000..03029a055a1b
--- /dev/null
+++ b/pkgs/by-name/me/merkaartor/package.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, gdal
+, proj
+, protobuf
+, qt5
+, withGeoimage ? true, exiv2
+, withGpsdlib ? (!stdenv.isDarwin), gpsd
+, withLibproxy ? false, libproxy
+, withZbar ? false, zbar
+}:
+
+stdenv.mkDerivation rec {
+  pname = "merkaartor";
+  version = "0.20.0";
+
+  src = fetchFromGitHub {
+    owner = "openstreetmap";
+    repo = "merkaartor";
+    rev = version;
+    hash = "sha256-oxLGhIE1qJ9+GOztD1HvrLGRGVO3gyy7Rc6CyzKTFec=";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config qt5.qttools qt5.wrapQtAppsHook ];
+
+  buildInputs = [ gdal proj protobuf qt5.qtnetworkauth qt5.qtsvg qt5.qtwebengine ]
+    ++ lib.optional withGeoimage exiv2
+    ++ lib.optional withGpsdlib gpsd
+    ++ lib.optional withLibproxy libproxy
+    ++ lib.optional withZbar zbar;
+
+  cmakeFlags = [
+    (lib.cmakeBool "GEOIMAGE" withGeoimage)
+    (lib.cmakeBool "GPSD" withGpsdlib)
+    (lib.cmakeBool "LIBPROXY" withLibproxy)
+    (lib.cmakeBool "WEBENGINE" true)
+    (lib.cmakeBool "ZBAR" withZbar)
+  ];
+
+  postInstall = lib.optionalString stdenv.isDarwin ''
+    mkdir -p $out/{Applications,bin}
+    mv $out/merkaartor.app $out/Applications
+    # Prevent wrapping, otherwise plugins will not be loaded
+    chmod -x $out/Applications/merkaartor.app/Contents/plugins/background/*.dylib
+    makeWrapper $out/{Applications/merkaartor.app/Contents/MacOS,bin}/merkaartor
+  '';
+
+  meta = {
+    description = "OpenStreetMap editor";
+    homepage = "http://merkaartor.be/";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "merkaartor";
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7deff9c7b8c4..32786879761a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31661,8 +31661,6 @@ with pkgs;
 
   mercurialFull = mercurial.override { fullBuild = true; };
 
-  merkaartor = libsForQt5.callPackage ../applications/misc/merkaartor { };
-
   mepo = callPackage ../applications/misc/mepo { };
 
   meshcentral = callPackage ../tools/admin/meshcentral { };
