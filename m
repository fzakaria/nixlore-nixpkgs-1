From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] python312Packages.h5py: small cleanup
Date: Mon, 15 Jul 2024 18:08:28 +0000
Message-ID: <327444.patch.cb74af26e868@nixpkgs.nixlore.dev>
In-Reply-To: <327444@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444/commits/cb74af26e868368737d1bc867482d518937390e3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h5py/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
index e7913af53081..83108125d4ce 100644
--- a/pkgs/development/python-modules/h5py/default.nix
+++ b/pkgs/development/python-modules/h5py/default.nix
@@ -4,7 +4,6 @@
   buildPythonPackage,
   pythonOlder,
   setuptools,
-  wheel,
   numpy,
   hdf5,
   cython_0,
@@ -40,7 +39,8 @@ buildPythonPackage rec {
     ./mpi4py-requirement.patch
   ];
 
-  # avoid strict pinning of numpy
+  # avoid strict pinning of numpy, can't be replaced with pythonRelaxDepsHook,
+  # see: https://github.com/NixOS/nixpkgs/issues/327941
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "numpy >=2.0.0rc1" "numpy"
@@ -59,10 +59,8 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     cython_0
-    numpy
     pkgconfig
     setuptools
-    wheel
   ];
 
   buildInputs = [ hdf5 ] ++ lib.optional mpiSupport mpi;
