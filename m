From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.qdldl: switch to pypa builder
Date: Sun, 05 Jan 2025 21:13:46 +0000
Message-ID: <371256.patch.2bddc9cbd88b@nixpkgs.nixlore.dev>
In-Reply-To: <371256@nixpkgs.nixlore.dev>
References: <371256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371256/commits/2bddc9cbd88bfa37987672748aca40498b51df4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qdldl/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/qdldl/default.nix b/pkgs/development/python-modules/qdldl/default.nix
index 868834d50c05..b1c08a87a074 100644
--- a/pkgs/development/python-modules/qdldl/default.nix
+++ b/pkgs/development/python-modules/qdldl/default.nix
@@ -3,8 +3,9 @@
   buildPythonPackage,
   fetchPypi,
   cmake,
-  pybind11,
   numpy,
+  pybind11,
+  setuptools,
   scipy,
   pytestCheckHook,
 }:
@@ -12,7 +13,7 @@
 buildPythonPackage rec {
   pname = "qdldl";
   version = "0.1.7.post5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -20,11 +21,15 @@ buildPythonPackage rec {
   };
 
   dontUseCmakeConfigure = true;
-  nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ pybind11 ];
+  build-system = [
+    cmake
+    numpy
+    pybind11
+    setuptools
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     scipy
   ];
