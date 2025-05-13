From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.qcengine: refactor
Date: Tue, 13 May 2025 09:36:22 +0000
Message-ID: <406724.patch.050c60a8788c@nixpkgs.nixlore.dev>
In-Reply-To: <406724@nixpkgs.nixlore.dev>
References: <406724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406724/commits/050c60a8788ce254042a762d877f48baa90567c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qcengine/default.nix       | 33 ++++++++++++++-----
 1 file changed, 25 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/qcengine/default.nix b/pkgs/development/python-modules/qcengine/default.nix
index 666d819d94d4..459edd42b611 100644
--- a/pkgs/development/python-modules/qcengine/default.nix
+++ b/pkgs/development/python-modules/qcengine/default.nix
@@ -2,38 +2,55 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  ipykernel,
+  msgpack,
+  networkx,
+  nglview,
+  numpy,
   psutil,
   py-cpuinfo,
   pydantic,
   pytestCheckHook,
-  pythonOlder,
   pyyaml,
   qcelemental,
-  msgpack,
+  scipy,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "qcengine";
   version = "0.32.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-HvvWak7a2djF6wDJaHsBltaG1dTGbKH7wjsngO+fh2U=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
+    msgpack
+    numpy
     psutil
     py-cpuinfo
     pydantic
     pyyaml
     qcelemental
-    msgpack
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  optional-dependencies = {
+    align = [
+      networkx
+      scipy
+    ];
+    viz = [
+      ipykernel
+      nglview
+    ];
+  };
+
+  nativeCheckInputs = [ pytestCheckHook ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "qcengine" ];
 
