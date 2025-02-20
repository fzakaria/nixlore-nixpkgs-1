From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.h5py: use environment to spare mpi4py setup.py substitutions
Date: Thu, 20 Feb 2025 13:14:06 +0000
Message-ID: <383649.patch.8224fea3dbe4@nixpkgs.nixlore.dev>
In-Reply-To: <383649@nixpkgs.nixlore.dev>
References: <383649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383649/commits/8224fea3dbe4fddbcb14c1174ee03cc575a043c2
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h5py/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
index 192fe6d7158b..26b2a38984ed 100644
--- a/pkgs/development/python-modules/h5py/default.nix
+++ b/pkgs/development/python-modules/h5py/default.nix
@@ -35,20 +35,19 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "mpi4py" ];
 
-  # avoid strict pinning of numpy and mpi4py, can't be replaced with
-  # pythonRelaxDepsHook, see: https://github.com/NixOS/nixpkgs/issues/327941
+  # Avoid strict pinning of Numpy, can't be replaced with pythonRelaxDepsHook,
+  # as these are build time dependencies. See:
+  # https://github.com/NixOS/nixpkgs/issues/327941
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "numpy >=2.0.0, <3" "numpy"
-    substituteInPlace setup.py \
-      --replace-fail "mpi4py ==3.1.4" "mpi4py" \
-      --replace-fail "mpi4py ==4.0.1" "mpi4py" \
-      --replace-fail "mpi4py ==3.1.6" "mpi4py"
   '';
 
   env = {
     HDF5_DIR = "${hdf5}";
     HDF5_MPI = if mpiSupport then "ON" else "OFF";
+    # See discussion at https://github.com/h5py/h5py/issues/2560
+    H5PY_SETUP_REQUIRES = 0;
   };
 
   postConfigure = ''
