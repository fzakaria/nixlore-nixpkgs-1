From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.hdf5plugin: 5.0.0 -> 5.1.0
Date: Tue, 13 May 2025 08:53:27 +0000
Message-ID: <406712.patch.75a918c9f044@nixpkgs.nixlore.dev>
In-Reply-To: <406712@nixpkgs.nixlore.dev>
References: <406712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406712/commits/75a918c9f0444d0f264874843ebddfbbbc945405
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release: https://github.com/silx-kit/hdf5plugin/releases/tag/v5.1.0

Of note is that they added a environment variable to build filters with system libraries
---
 .../python-modules/hdf5plugin/default.nix     | 38 ++++++++++++++++++-
 pkgs/top-level/python-packages.nix            |  4 +-
 2 files changed, 39 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hdf5plugin/default.nix b/pkgs/development/python-modules/hdf5plugin/default.nix
index a5d53bd09420..29fee28b2d25 100644
--- a/pkgs/development/python-modules/hdf5plugin/default.nix
+++ b/pkgs/development/python-modules/hdf5plugin/default.nix
@@ -5,30 +5,64 @@
   setuptools,
   py-cpuinfo,
   h5py,
+  pkgconfig,
+  c-blosc2,
+  charls,
+  lz4,
+  zlib,
+  zstd,
 }:
 
 buildPythonPackage rec {
   pname = "hdf5plugin";
-  version = "5.0.0";
+  version = "5.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "silx-kit";
     repo = "hdf5plugin";
     tag = "v${version}";
-    hash = "sha256-6lEU8ZGJKazDqloel5QcaXAbNGzV1fAbAjYC/hFUOdI=";
+    hash = "sha256-12OWsNZfKToNLyokNrwgPc7WRISJI4nRA0J/zwgCZwI=";
   };
 
   build-system = [
     setuptools
     py-cpuinfo
+    pkgconfig # only needed if HDF5PLUGIN_SYSTEM_LIBRARIES is used
   ];
 
   dependencies = [ h5py ];
 
+  buildInputs = [
+    #c-blosc
+    c-blosc2
+    # bzip2_1_1
+    charls
+    lz4
+    # snappy
+    # zfp
+    zlib
+    zstd
+  ];
+
+  # opt-in to use use system libs instead
+  env.HDF5PLUGIN_SYSTEM_LIBRARIES = lib.concatStringsSep "," [
+    #"blosc" # AssertionError: 4000 not less than 4000
+    "blosc2"
+    # "bz2" # only works with bzip2_1_1
+    "charls"
+    "lz4"
+    # "snappy" # snappy tests fail
+    # "sperr" # not packaged?
+    # "zfp" #  pkgconfig: (lib)zfp not found
+    "zlib"
+    "zstd"
+  ];
+
   checkPhase = ''
     python test/test.py
   '';
+
   pythonImportsCheck = [ "hdf5plugin" ];
 
   preBuild = ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 157e7314e4f7..a0283e145bd7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6127,7 +6127,9 @@ self: super: with self; {
 
   hdbscan = callPackage ../development/python-modules/hdbscan { };
 
-  hdf5plugin = callPackage ../development/python-modules/hdf5plugin { };
+  hdf5plugin = callPackage ../development/python-modules/hdf5plugin {
+    inherit (pkgs) zstd lz4;
+  };
 
   hdfs = callPackage ../development/python-modules/hdfs { };
 
