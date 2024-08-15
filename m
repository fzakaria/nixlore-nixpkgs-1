From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] shapelib: move to by-name
Date: Thu, 15 Aug 2024 03:50:27 +0000
Message-ID: <334765.patch.f75ba5aaa4b4@nixpkgs.nixlore.dev>
In-Reply-To: <334765@nixpkgs.nixlore.dev>
References: <334765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334765/commits/f75ba5aaa4b488bacf6228d52136792713cbc411
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shapelib/package.nix          | 26 +++++++++++++++++++
 .../libraries/shapelib/default.nix            | 26 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 26 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/by-name/sh/shapelib/package.nix
 delete mode 100644 pkgs/development/libraries/shapelib/default.nix

diff --git a/pkgs/by-name/sh/shapelib/package.nix b/pkgs/by-name/sh/shapelib/package.nix
new file mode 100644
index 000000000000..f61012840e9d
--- /dev/null
+++ b/pkgs/by-name/sh/shapelib/package.nix
@@ -0,0 +1,26 @@
+{ lib
+, stdenv
+, fetchurl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "shapelib";
+  version = "1.6.1";
+
+  src = fetchurl {
+    url = "https://download.osgeo.org/shapelib/shapelib-${version}.tar.gz";
+    sha256 = "sha256-XakKYOJUQPEI9OjpVzK/qD7eE8jgwrz4CuQQBsyOvCA=";
+  };
+
+  doCheck = true;
+  preCheck = ''
+    patchShebangs tests contrib/tests
+  '';
+
+  meta = with lib; {
+    description = "C Library for reading, writing and updating ESRI Shapefiles";
+    homepage = "http://shapelib.maptools.org/";
+    license = licenses.gpl2;
+    maintainers = with maintainers; teams.geospatial.members ++ [ ehmry ];
+  };
+}
diff --git a/pkgs/development/libraries/shapelib/default.nix b/pkgs/development/libraries/shapelib/default.nix
deleted file mode 100644
index f61012840e9d..000000000000
--- a/pkgs/development/libraries/shapelib/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-}:
-
-stdenv.mkDerivation rec {
-  pname = "shapelib";
-  version = "1.6.1";
-
-  src = fetchurl {
-    url = "https://download.osgeo.org/shapelib/shapelib-${version}.tar.gz";
-    sha256 = "sha256-XakKYOJUQPEI9OjpVzK/qD7eE8jgwrz4CuQQBsyOvCA=";
-  };
-
-  doCheck = true;
-  preCheck = ''
-    patchShebangs tests contrib/tests
-  '';
-
-  meta = with lib; {
-    description = "C Library for reading, writing and updating ESRI Shapefiles";
-    homepage = "http://shapelib.maptools.org/";
-    license = licenses.gpl2;
-    maintainers = with maintainers; teams.geospatial.members ++ [ ehmry ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2031b4382b9..35890a0ce4bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23689,8 +23689,6 @@ with pkgs;
   };
   csfml = callPackage ../development/libraries/csfml { };
 
-  shapelib = callPackage ../development/libraries/shapelib { };
-
   sharness = callPackage ../development/libraries/sharness { };
 
   shibboleth-sp = callPackage ../development/libraries/shibboleth-sp { };
