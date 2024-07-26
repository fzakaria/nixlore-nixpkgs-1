From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.traittypes: modernize
Date: Fri, 26 Jul 2024 18:17:17 +0000
Message-ID: <330236.patch.e220b2cf081e@nixpkgs.nixlore.dev>
In-Reply-To: <330236@nixpkgs.nixlore.dev>
References: <330236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330236/commits/e220b2cf081e70c942e4ca117c970b710941a370
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/traittypes/default.nix           | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/traittypes/default.nix b/pkgs/development/python-modules/traittypes/default.nix
index aa1771159fd6..e00ebe4ce1b7 100644
--- a/pkgs/development/python-modules/traittypes/default.nix
+++ b/pkgs/development/python-modules/traittypes/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   isPy27,
   pytestCheckHook,
+  setuptools,
   numpy,
   pandas,
   xarray,
@@ -12,8 +13,8 @@
 
 buildPythonPackage rec {
   pname = "traittypes";
-  format = "setuptools";
   version = "0.2.1-unstable-2020-07-17";
+  pyproject = true;
 
   disabled = isPy27;
 
@@ -29,7 +30,9 @@ buildPythonPackage rec {
       --replace-fail "np.int" "int"
   '';
 
-  propagatedBuildInputs = [ traitlets ];
+  build-system = [ setuptools ];
+
+  dependencies = [ traitlets ];
 
   nativeCheckInputs = [
     numpy
@@ -40,10 +43,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "traittypes" ];
 
-  meta = with lib; {
+  meta = {
     description = "Trait types for NumPy, SciPy, XArray, and Pandas";
     homepage = "https://github.com/jupyter-widgets/traittypes";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ bcdarwin ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ bcdarwin ];
   };
 }
