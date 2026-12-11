From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] pdi: 1.9.2 -> 1.13.0
Date: Fri, 11 Dec 2026 15:53:09 +0000
Message-ID: <600860.patch.2d568bc88f0f@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/2d568bc88f0f2f2800dcacbdc97331796f4e8203
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdi/package.nix | 24 +++++-------------------
 1 file changed, 5 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/pd/pdi/package.nix b/pkgs/by-name/pd/pdi/package.nix
index 56752e5486ae..74621d468e13 100644
--- a/pkgs/by-name/pd/pdi/package.nix
+++ b/pkgs/by-name/pd/pdi/package.nix
@@ -15,6 +15,7 @@
   gbenchmark,
   libyaml,
   mpi,
+  netcdf,
   spdlog,
 
   # passthru
@@ -32,32 +33,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdi";
-  version = "1.9.2";
+  version = "1.13.0";
 
   src = fetchFromGitHub {
     owner = "pdidev";
     repo = "pdi";
     tag = finalAttrs.version;
-    hash = "sha256-bbhsMbTVvG19vtkZyOiCRH168kCFk2ahSFc7davfXzo=";
+    hash = "sha256-JE2v1ymdiDEQQUrRXV/nciuld9iWA8lOM5NKuCyJdXg=";
   };
 
-  postPatch =
-    # Current hdf5 version in nixpkgs is 1.14.4.3 which is 4 numbers long and doesn't match the 3 number regex. :')
-    # Patch it to make it match a 4 number-long version.
-    ''
-      substituteInPlace plugins/decl_hdf5/cmake/FindHDF5.cmake \
-        --replace-fail '"H5_VERSION[ \t]+\"([0-9]+\\.[0-9]+\\.[0-9]+)' '"H5_VERSION[ \t]+\"([0-9]+\\.[0-9]+\\.[0-9]+(\\.[0-9]+)*)'
-    ''
-    # CMake 4 dropped support of versions lower than 3.5,
-    # versions lower than 3.10 are deprecated.
-    # "https://github.com/NixOS/nixpkgs/issues/445447"
-    + ''
-      substituteInPlace vendor/zpp-1.0.16/zpp/cmake/Zpp.cmake \
-        --replace-fail \
-          "cmake_minimum_required(VERSION 3.0)" \
-          "cmake_minimum_required(VERSION 3.10)"
-    '';
-
   nativeBuildInputs = [
     cmake
     gfortran
@@ -72,12 +56,14 @@ stdenv.mkDerivation (finalAttrs: {
     hdf5-mpi
     libyaml
     mpi
+    netcdf
     spdlog
   ];
 
   cmakeFlags = [
     # Force using nix gbenchmark instead of vendored version
     (lib.cmakeFeature "USE_benchmark" "SYSTEM")
+    (lib.cmakeBool "BUILD_NETCDF_PARALLEL" false)
   ];
 
   passthru = {
