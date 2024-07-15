From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] geographiclib: migrate to by-name
Date: Mon, 15 Jul 2024 00:32:11 +0000
Message-ID: <327223.patch.467da8d5988e@nixpkgs.nixlore.dev>
In-Reply-To: <327223@nixpkgs.nixlore.dev>
References: <327223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327223/commits/467da8d5988eae06ff133a4efc51fea5824cdb3d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geographiclib/package.nix     | 34 +++++++++++++++++++
 .../libraries/geographiclib/default.nix       | 34 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 34 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/ge/geographiclib/package.nix
 delete mode 100644 pkgs/development/libraries/geographiclib/default.nix

diff --git a/pkgs/by-name/ge/geographiclib/package.nix b/pkgs/by-name/ge/geographiclib/package.nix
new file mode 100644
index 000000000000..cb733559ccb7
--- /dev/null
+++ b/pkgs/by-name/ge/geographiclib/package.nix
@@ -0,0 +1,34 @@
+{ lib, stdenv, fetchFromGitHub, cmake, doxygen }:
+
+stdenv.mkDerivation rec {
+  pname = "geographiclib";
+  version = "2.4";
+
+  src = fetchFromGitHub {
+    owner = "geographiclib";
+    repo = "geographiclib";
+    rev = "v${version}";
+    hash = "sha256-1CuB3H4KFFRo8wdFaa9NQLBdT8HxK2AdiVkEhbeYagM=";
+  };
+
+  nativeBuildInputs = [ cmake doxygen ];
+
+  cmakeFlags = [
+    "-DBUILD_DOCUMENTATION=ON"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+  ];
+
+  meta = with lib; {
+    description = "C++ geographic library";
+    longDescription = ''
+      GeographicLib is a small C++ library for:
+      * geodesic and rhumb line calculations
+      * conversions between geographic, UTM, UPS, MGRS, geocentric, and local cartesian coordinates
+      * gravity (e.g., EGM2008) and geomagnetic field (e.g., WMM2020) calculations
+    '';
+    homepage = "https://geographiclib.sourceforge.io/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sikmir ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/geographiclib/default.nix b/pkgs/development/libraries/geographiclib/default.nix
deleted file mode 100644
index cb733559ccb7..000000000000
--- a/pkgs/development/libraries/geographiclib/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, doxygen }:
-
-stdenv.mkDerivation rec {
-  pname = "geographiclib";
-  version = "2.4";
-
-  src = fetchFromGitHub {
-    owner = "geographiclib";
-    repo = "geographiclib";
-    rev = "v${version}";
-    hash = "sha256-1CuB3H4KFFRo8wdFaa9NQLBdT8HxK2AdiVkEhbeYagM=";
-  };
-
-  nativeBuildInputs = [ cmake doxygen ];
-
-  cmakeFlags = [
-    "-DBUILD_DOCUMENTATION=ON"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-  ];
-
-  meta = with lib; {
-    description = "C++ geographic library";
-    longDescription = ''
-      GeographicLib is a small C++ library for:
-      * geodesic and rhumb line calculations
-      * conversions between geographic, UTM, UPS, MGRS, geocentric, and local cartesian coordinates
-      * gravity (e.g., EGM2008) and geomagnetic field (e.g., WMM2020) calculations
-    '';
-    homepage = "https://geographiclib.sourceforge.io/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a66aaf888fc3..092d2af7623c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20613,8 +20613,6 @@ with pkgs;
 
   geogram = callPackage ../development/libraries/geogram { };
 
-  geographiclib = callPackage ../development/libraries/geographiclib { };
-
   geoip = callPackage ../development/libraries/geoip { };
 
   geoipjava = callPackage ../development/libraries/java/geoipjava { };
