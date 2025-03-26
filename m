From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sparsezoo: fix by relaxing numpy
Date: Wed, 26 Mar 2025 00:01:23 +0000
Message-ID: <393245.patch.8cf0204989bb@nixpkgs.nixlore.dev>
In-Reply-To: <393245@nixpkgs.nixlore.dev>
References: <393245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393245/commits/8cf0204989bb00af79a249a7424b7a3a797614e4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sparsezoo/default.nix        | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/sparsezoo/default.nix b/pkgs/development/python-modules/sparsezoo/default.nix
index e0b6ea54f89e..9df360195f92 100644
--- a/pkgs/development/python-modules/sparsezoo/default.nix
+++ b/pkgs/development/python-modules/sparsezoo/default.nix
@@ -11,13 +11,13 @@
   geocoder,
   numpy,
   onnx,
-  pyyaml,
-  requests,
-  tqdm,
   pandas,
   protobuf,
   py-machineid,
   pydantic,
+  pyyaml,
+  requests,
+  tqdm,
 
   # checks
   matplotlib,
@@ -38,20 +38,23 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [ "onnx" ];
+  pythonRelaxDeps = [
+    "numpy"
+    "onnx"
+  ];
 
   dependencies = [
     click
     geocoder
     numpy
     onnx
-    pyyaml
-    requests
-    tqdm
     pandas
     protobuf
     py-machineid
     pydantic
+    pyyaml
+    requests
+    tqdm
   ];
 
   pythonImportsCheck = [ "sparsezoo" ];
