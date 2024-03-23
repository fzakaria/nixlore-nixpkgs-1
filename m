From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf5_1_10: drop
Date: Sat, 23 Mar 2024 21:46:37 +0000
Message-ID: <298462.patch.789faa8cb4ee@nixpkgs.nixlore.dev>
In-Reply-To: <298462@nixpkgs.nixlore.dev>
References: <298462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298462/commits/789faa8cb4ee1fdfd88d3050a5f1d347daaf9a8f
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last remaining usage of it was `rPackages.Rhdf5lib` which now seems to
build fine with `hdf5`.
---
 pkgs/development/r-modules/default.nix |  7 +---
 pkgs/tools/misc/hdf5/1.10.nix          | 55 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 pkgs/top-level/all-packages.nix        |  2 -
 4 files changed, 3 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/tools/misc/hdf5/1.10.nix

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 80faec70b36b..a3b71773af51 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1432,12 +1432,9 @@ let
       buildInputs = attrs.buildInputs ++ [ opencvGtk ];
     });
 
-    Rhdf5lib = let
-      hdf5 = pkgs.hdf5_1_10.overrideAttrs (attrs: {configureFlags = attrs.configureFlags ++ ["--enable-cxx"];});
-    in old.Rhdf5lib.overrideAttrs (attrs: {
-      propagatedBuildInputs = attrs.propagatedBuildInputs ++ [ hdf5.dev pkgs.libaec ];
+    Rhdf5lib = old.Rhdf5lib.overrideAttrs (attrs: {
+      propagatedBuildInputs = attrs.propagatedBuildInputs ++ [ pkgs.hdf5.dev pkgs.libaec ];
       patches = [ ./patches/Rhdf5lib.patch ];
-      passthru.hdf5 = hdf5;
     });
 
     rhdf5filters = old.rhdf5filters.overrideAttrs (attrs: {
diff --git a/pkgs/tools/misc/hdf5/1.10.nix b/pkgs/tools/misc/hdf5/1.10.nix
deleted file mode 100644
index dda8fd3a8fa4..000000000000
--- a/pkgs/tools/misc/hdf5/1.10.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, removeReferencesTo
-, zlibSupport ? true
-, zlib
-, enableShared ? !stdenv.hostPlatform.isStatic
-, javaSupport ? false
-, jdk
-}:
-
-let inherit (lib) optional; in
-
-stdenv.mkDerivation rec {
-  version = "1.10.11";
-  pname = "hdf5";
-  src = fetchurl {
-    url = "https://support.hdfgroup.org/ftp/HDF5/releases/hdf5-${lib.versions.majorMinor version}/${pname}-${version}/src/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-Cvx32lxGIXcJR1u++8qRwMtvHqYozNjDYZbPbFpN4wQ=";
-  };
-
-  outputs = [ "out" "dev" ];
-
-  buildInputs = optional javaSupport jdk;
-
-  nativeBuildInputs = [ removeReferencesTo ];
-
-  propagatedBuildInputs = optional zlibSupport zlib;
-
-  configureFlags = optional enableShared "--enable-shared"
-    ++ optional javaSupport "--enable-java";
-
-  patches = [ ];
-
-  postInstall = ''
-    find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
-    moveToOutput 'bin/h5cc' "''${!outputDev}"
-    moveToOutput 'bin/h5c++' "''${!outputDev}"
-    moveToOutput 'bin/h5fc' "''${!outputDev}"
-    moveToOutput 'bin/h5pcc' "''${!outputDev}"
-  '';
-
-  meta = {
-    description = "Data model, library, and file format for storing and managing data";
-    longDescription = ''
-      HDF5 supports an unlimited variety of datatypes, and is designed for flexible and efficient
-      I/O and for high volume and complex data. HDF5 is portable and is extensible, allowing
-      applications to evolve in their use of HDF5. The HDF5 Technology suite includes tools and
-      applications for managing, manipulating, viewing, and analyzing data in the HDF5 format.
-    '';
-    license = lib.licenses.bsd3; # Lawrence Berkeley National Labs BSD 3-Clause variant
-    homepage = "https://www.hdfgroup.org/HDF5/";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 12a5057bc5f7..6180d08827ac 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -497,6 +497,7 @@ mapAliases ({
 
   haxe_3_2 = throw "'haxe_3_2' has been removed because it is old and no longer used by any packages in nixpkgs"; # Added 2023-03-15
   haxe_3_4 = throw "'haxe_3_4' has been removed because it is old and no longer used by any packages in nixpkgs"; # Added 2023-03-15
+  hdf5_1_10 = throw "'hdf5_1_10' has been removed. It is no longer supported upstream nor used by any packages in nixpkgs, please use 'hdf5' instead."; # Added 2024-03-23
   hepmc = throw "'hepmc' has been renamed to/replaced by 'hepmc2'"; # Converted to throw 2023-09-10
   hip = throw "'hip' has been removed in favor of 'rocmPackages.clr'"; # Added 2023-10-08
   hipcc = throw "'hipcc' has been replaced with 'rocmPackages.hipcc'"; # Added 2023-10-08
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92b34d44c36c..b4909cfe9a48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9057,8 +9057,6 @@ with pkgs;
     fortran = gfortran;
   };
 
-  hdf5_1_10 = callPackage ../tools/misc/hdf5/1.10.nix { };
-
   hdf5-mpi = hdf5.override {
     mpiSupport = true;
     cppSupport = false;
