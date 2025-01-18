From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python312Packages.qdldl: switch to pypa builder
Date: Sat, 18 Jan 2025 19:17:17 +0000
Message-ID: <374868.patch.2afec94d76e7@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/2afec94d76e7d422e5180432784dda3676a78e1c
X-GitHub-Login: jrhahn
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
