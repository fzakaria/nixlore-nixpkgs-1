From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.olefile: refactor
Date: Sun, 03 Dec 2023 09:16:18 +0000
Message-ID: <271827.patch.ac6997914256@nixpkgs.nixlore.dev>
In-Reply-To: <271827@nixpkgs.nixlore.dev>
References: <271827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271827/commits/ac69979142560ed6b057425327d9a2e2305b3d2a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/olefile/default.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/olefile/default.nix b/pkgs/development/python-modules/olefile/default.nix
index f0df020d39c3..9cde974e3237 100644
--- a/pkgs/development/python-modules/olefile/default.nix
+++ b/pkgs/development/python-modules/olefile/default.nix
@@ -2,19 +2,27 @@
 , buildPythonPackage
 , fetchPypi
 , pytestCheckHook
+, pythonOlder
+, setuptools
 }:
 
 buildPythonPackage rec {
   pname = "olefile";
   version = "0.47";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
     extension = "zip";
-    sha256 = "sha256-WZODOBoL89+9kyygymUVrNF07UiHDL9/7hI9aYwZLBw=";
+    hash = "sha256-WZODOBoL89+9kyygymUVrNF07UiHDL9/7hI9aYwZLBw=";
   };
 
+  nativeBuildInputs = [
+    setuptools
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
   ];
@@ -25,7 +33,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Python package to parse, read and write Microsoft OLE2 files";
-    homepage = "https://www.decalage.info/python/olefileio";
+    homepage = "https://olefile.readthedocs.io/";
     # BSD2 + reference to Pillow
     # http://olefile.readthedocs.io/en/latest/License.html
     license = with licenses; [ bsd2 /* and */ hpnd ];
