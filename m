From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python313Packages.trimesh: add optional-dependencies.easy
Date: Mon, 21 Apr 2025 17:29:52 +0000
Message-ID: <400578.patch.ed88e2ef17b2@nixpkgs.nixlore.dev>
In-Reply-To: <400578@nixpkgs.nixlore.dev>
References: <400578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400578/commits/ed88e2ef17b28ae56f34a2dfcc9867fc5c17c8d3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trimesh/default.nix        | 41 ++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/trimesh/default.nix b/pkgs/development/python-modules/trimesh/default.nix
index 10e2d252dc21..fb16df1046bc 100644
--- a/pkgs/development/python-modules/trimesh/default.nix
+++ b/pkgs/development/python-modules/trimesh/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  python,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -7,6 +8,7 @@
   pythonOlder,
   numpy,
   lxml,
+  trimesh,
 }:
 
 buildPythonPackage rec {
@@ -27,6 +29,31 @@ buildPythonPackage rec {
 
   dependencies = [ numpy ];
 
+  optional-dependencies = with python.pkgs; {
+    easy =
+      [
+        colorlog
+        manifold3d
+        charset-normalizer
+        lxml
+        jsonschema
+        networkx
+        svg-path
+        pycollada
+        shapely
+        xxhash
+        rtree
+        httpx
+        scipy
+        pillow
+        # vhacdx # not packaged
+        mapbox-earcut
+      ]
+      ++ lib.optionals embreex.meta.available [
+        embreex
+      ];
+  };
+
   nativeCheckInputs = [
     lxml
     pytestCheckHook
@@ -39,7 +66,19 @@ buildPythonPackage rec {
 
   pytestFlagsArray = [ "tests/test_minimal.py" ];
 
-  pythonImportsCheck = [ "trimesh" ];
+  pythonImportsCheck = [
+    "trimesh"
+    "trimesh.ray"
+    "trimesh.path"
+    "trimesh.path.exchange"
+    "trimesh.scene"
+    "trimesh.voxel"
+    "trimesh.visual"
+    "trimesh.viewer"
+    "trimesh.exchange"
+    "trimesh.resources"
+    "trimesh.interfaces"
+  ];
 
   meta = {
     description = "Python library for loading and using triangular meshes";
