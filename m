From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.booleanoperations: refactor
Date: Mon, 30 Dec 2024 15:47:53 +0000
Message-ID: <369431.patch.60661932d84b@nixpkgs.nixlore.dev>
In-Reply-To: <369431@nixpkgs.nixlore.dev>
References: <369431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369431/commits/60661932d84b4c2debad46422df585e2cdcceffd
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../booleanoperations/default.nix             | 29 ++++++++++++-------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/booleanoperations/default.nix b/pkgs/development/python-modules/booleanoperations/default.nix
index ca2518dbb4ea..9ade956db688 100644
--- a/pkgs/development/python-modules/booleanoperations/default.nix
+++ b/pkgs/development/python-modules/booleanoperations/default.nix
@@ -3,41 +3,48 @@
   buildPythonPackage,
   fetchPypi,
   fonttools,
-  fs,
   pyclipper,
   defcon,
   fontpens,
+  setuptools,
   setuptools-scm,
-  pytest,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "booleanoperations";
   version = "0.9.0";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "booleanOperations";
     inherit version;
-    sha256 = "1f41lb19m8azchl1aqz6j5ycbspb8jsf1cnn42hlydxd68f85ylc";
+    hash = "sha256-jPqCHDKtN0+hINay4LRE6+rFfJHmYxUoZF+hmsKigbg=";
     extension = "zip";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     fonttools
-    fs
     pyclipper
+  ];
+
+  pythonImportsCheck = [ "booleanOperations" ];
+
+  nativeCheckInputs = [
     defcon
     fontpens
+    pytestCheckHook
   ];
 
-  nativeCheckInputs = [ pytest ];
-
-  meta = with lib; {
+  meta = {
     description = "Boolean operations on paths";
     homepage = "https://github.com/typemytype/booleanOperations";
-    license = licenses.mit;
-    maintainers = [ maintainers.sternenseemann ];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.sternenseemann ];
   };
 }
