From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.lml: refactor
Date: Fri, 21 Mar 2025 21:03:10 +0000
Message-ID: <391946.patch.e589a04f5e0c@nixpkgs.nixlore.dev>
In-Reply-To: <391946@nixpkgs.nixlore.dev>
References: <391946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391946/commits/e589a04f5e0ca048e93fce24e58bb4446a632447
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lml/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/lml/default.nix b/pkgs/development/python-modules/lml/default.nix
index 52b704e9cdfa..1c8d67e9ab8a 100644
--- a/pkgs/development/python-modules/lml/default.nix
+++ b/pkgs/development/python-modules/lml/default.nix
@@ -4,18 +4,21 @@
   fetchPypi,
   pytestCheckHook,
   mock,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "lml";
   version = "0.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-jdWvtDZ6WT0c2yFEoFh0zZk49SZr67DJ4UEyAEI8DXQ=";
+    hash = "sha256-jdWvtDZ6WT0c2yFEoFh0zZk49SZr67DJ4UEyAEI8DXQ=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     pytestCheckHook
     mock
@@ -25,8 +28,9 @@ buildPythonPackage rec {
   doCheck = false;
 
   meta = {
-    description = "Load me later. A lazy plugin management system for Python";
+    description = "Plugin management system for Python";
     homepage = "http://lml.readthedocs.io/";
+    changelog = "https://github.com/python-lml/lml/releases/tag/v${version}";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
