From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.tess: refactor
Date: Fri, 10 Jan 2025 14:59:05 +0000
Message-ID: <372675.patch.867e93e80cbd@nixpkgs.nixlore.dev>
In-Reply-To: <372675@nixpkgs.nixlore.dev>
References: <372675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372675/commits/867e93e80cbd19d2a2af1a7525bfec889e2bd3f6
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tess/default.nix           | 26 +++++++++++++++----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/tess/default.nix b/pkgs/development/python-modules/tess/default.nix
index 9b7a543ec708..aa7608b5e62c 100644
--- a/pkgs/development/python-modules/tess/default.nix
+++ b/pkgs/development/python-modules/tess/default.nix
@@ -3,31 +3,47 @@
   buildPythonPackage,
   fetchPypi,
   cython,
+  setuptools,
   numpy,
   scipy,
+  pytestCheckHook,
+  python,
 }:
 
 buildPythonPackage rec {
   pname = "tess";
   version = "0.3.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-5Ic06+K7CWRh1t2v3aJ5JlBACvHXqQyYzvU71jZJFtI=";
   };
 
-  buildInputs = [ cython ];
+  build-system = [
+    cython
+    setuptools
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     scipy
   ];
 
-  meta = with lib; {
+  pythonImportsCheck = [ "tess" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [ "tess/tests.py" ];
+
+  preCheck = ''
+    cd $out/${python.sitePackages}
+  '';
+
+  meta = {
     description = "Module for calculating and analyzing Voronoi tessellations";
     homepage = "https://tess.readthedocs.org";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
