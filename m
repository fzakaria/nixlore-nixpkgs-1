From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] python312Packages.h5py: don't propagate numpy_1
Date: Fri, 30 Aug 2024 06:40:47 +0000
Message-ID: <338334.patch.6932bf09c709@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334/commits/6932bf09c709bd8b95e8b84aa5b40149af7b1f66
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h5py/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
index 13a464dccb4c..7094f52165f4 100644
--- a/pkgs/development/python-modules/h5py/default.nix
+++ b/pkgs/development/python-modules/h5py/default.nix
@@ -73,10 +73,15 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  buildInputs = [ hdf5 ] ++ lib.optional mpiSupport mpi;
+  buildInputs = [
+    hdf5
+    # intentionally not propagating it, to allow anyone to use either numpy_1
+    # or numpy_2
+    numpy
+  ] ++ lib.optional mpiSupport mpi;
 
   propagatedBuildInputs =
-    [ numpy ]
+    [ ]
     ++ lib.optionals mpiSupport [
       mpi4py
       openssh
