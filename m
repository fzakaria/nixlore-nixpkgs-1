From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libspatialindex: migrate to by-name
Date: Tue, 17 Sep 2024 17:44:39 +0000
Message-ID: <342589.patch.27336c661940@nixpkgs.nixlore.dev>
In-Reply-To: <342589@nixpkgs.nixlore.dev>
References: <342589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342589/commits/27336c661940b1aff02e3e122c0756c4d712d84b
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libspatialindex/package.nix   | 45 +++++++++++++++++++
 .../libraries/libspatialindex/default.nix     | 45 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/li/libspatialindex/package.nix
 delete mode 100644 pkgs/development/libraries/libspatialindex/default.nix

diff --git a/pkgs/by-name/li/libspatialindex/package.nix b/pkgs/by-name/li/libspatialindex/package.nix
new file mode 100644
index 000000000000..e8cce6133c1f
--- /dev/null
+++ b/pkgs/by-name/li/libspatialindex/package.nix
@@ -0,0 +1,45 @@
+{ lib, stdenv, fetchFromGitHub, cmake, fixDarwinDylibNames }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libspatialindex";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "libspatialindex";
+    repo = "libspatialindex";
+    rev = finalAttrs.version;
+    hash = "sha256-hZyAXz1ddRStjZeqDf4lYkV/g0JLqLy7+GrSUh75k20=";
+  };
+
+  postPatch = ''
+    patchShebangs test/
+  '';
+
+  nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
+
+    # The cmake package does not handle absolute CMAKE_INSTALL_INCLUDEDIR
+    # correctly (setting it to an absolute path causes include files to go to
+    # $out/$out/include,  because the absolute path is interpreted with root
+    # at $out).
+    # See: https://github.com/NixOS/nixpkgs/issues/144170
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+  ];
+
+  doCheck = true;
+
+  postFixup = lib.optionalString stdenv.isDarwin ''
+    install_name_tool -change "@rpath/libspatialindex.7.dylib" "$out/lib/libspatialindex.7.dylib" $out/lib/libspatialindex_c.dylib
+  '';
+
+  meta = with lib; {
+    description = "Extensible spatial index library in C++";
+    homepage = "https://libspatialindex.org";
+    license = licenses.mit;
+    maintainers = teams.geospatial.members;
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/libspatialindex/default.nix b/pkgs/development/libraries/libspatialindex/default.nix
deleted file mode 100644
index e8cce6133c1f..000000000000
--- a/pkgs/development/libraries/libspatialindex/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, fixDarwinDylibNames }:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libspatialindex";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "libspatialindex";
-    repo = "libspatialindex";
-    rev = finalAttrs.version;
-    hash = "sha256-hZyAXz1ddRStjZeqDf4lYkV/g0JLqLy7+GrSUh75k20=";
-  };
-
-  postPatch = ''
-    patchShebangs test/
-  '';
-
-  nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.isDarwin fixDarwinDylibNames;
-
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
-
-    # The cmake package does not handle absolute CMAKE_INSTALL_INCLUDEDIR
-    # correctly (setting it to an absolute path causes include files to go to
-    # $out/$out/include,  because the absolute path is interpreted with root
-    # at $out).
-    # See: https://github.com/NixOS/nixpkgs/issues/144170
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-  ];
-
-  doCheck = true;
-
-  postFixup = lib.optionalString stdenv.isDarwin ''
-    install_name_tool -change "@rpath/libspatialindex.7.dylib" "$out/lib/libspatialindex.7.dylib" $out/lib/libspatialindex_c.dylib
-  '';
-
-  meta = with lib; {
-    description = "Extensible spatial index library in C++";
-    homepage = "https://libspatialindex.org";
-    license = licenses.mit;
-    maintainers = teams.geospatial.members;
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f5a5ece5be8..3f553a3aad40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21845,8 +21845,6 @@ with pkgs;
 
   libspatialaudio = callPackage ../development/libraries/libspatialaudio { };
 
-  libspatialindex = callPackage ../development/libraries/libspatialindex { };
-
   libspatialite = callPackage ../development/libraries/libspatialite { };
 
   libstatgrab = callPackage ../development/libraries/libstatgrab {
