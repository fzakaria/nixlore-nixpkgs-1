From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.scikit-bio: format with nixfmt
Date: Mon, 06 May 2024 15:17:53 +0000
Message-ID: <309586.patch.5a9fabb4ecef@nixpkgs.nixlore.dev>
In-Reply-To: <309586@nixpkgs.nixlore.dev>
References: <309586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309586/commits/5a9fabb4ecef0925bef4332a31b30a42dcfae703
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-bio/default.nix     | 59 ++++++++++++-------
 1 file changed, 38 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-bio/default.nix b/pkgs/development/python-modules/scikit-bio/default.nix
index 2f49063ae06c..ec86d092af42 100644
--- a/pkgs/development/python-modules/scikit-bio/default.nix
+++ b/pkgs/development/python-modules/scikit-bio/default.nix
@@ -1,22 +1,23 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, cython
-, lockfile
-, cachecontrol
-, decorator
-, h5py
-, ipython
-, matplotlib
-, natsort
-, numpy
-, pandas
-, scipy
-, hdmedians
-, scikit-learn
-, coverage
-, python
-, isPy3k
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  cython,
+  lockfile,
+  cachecontrol,
+  decorator,
+  h5py,
+  ipython,
+  matplotlib,
+  natsort,
+  numpy,
+  pandas,
+  scipy,
+  hdmedians,
+  scikit-learn,
+  coverage,
+  python,
+  isPy3k,
 }:
 
 buildPythonPackage rec {
@@ -32,7 +33,20 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ cython ];
   nativeCheckInputs = [ coverage ];
-  propagatedBuildInputs = [ lockfile cachecontrol decorator ipython matplotlib natsort numpy pandas scipy h5py hdmedians scikit-learn ];
+  propagatedBuildInputs = [
+    lockfile
+    cachecontrol
+    decorator
+    ipython
+    matplotlib
+    natsort
+    numpy
+    pandas
+    scipy
+    h5py
+    hdmedians
+    scikit-learn
+  ];
 
   # cython package not included for tests
   doCheck = false;
@@ -47,7 +61,10 @@ buildPythonPackage rec {
     homepage = "http://scikit-bio.org/";
     description = "Data structures, algorithms and educational resources for bioinformatics";
     license = licenses.bsd3;
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = [
+      "x86_64-linux"
+      "x86_64-darwin"
+    ];
     maintainers = [ ];
   };
 }
