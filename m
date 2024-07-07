From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.ipython-genutils: replace nose with pynose
Date: Sun, 07 Jul 2024 08:20:12 +0000
Message-ID: <325200.patch.41fe1e8962d6@nixpkgs.nixlore.dev>
In-Reply-To: <325200@nixpkgs.nixlore.dev>
References: <325200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325200/commits/41fe1e8962d676db05f60ddca190b6d4f289f427
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ipython-genutils/default.nix    | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ipython-genutils/default.nix b/pkgs/development/python-modules/ipython-genutils/default.nix
index a0f8717de4b6..a719905c2fc6 100644
--- a/pkgs/development/python-modules/ipython-genutils/default.nix
+++ b/pkgs/development/python-modules/ipython-genutils/default.nix
@@ -3,9 +3,8 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
-  nose,
+  pynose,
   pytestCheckHook,
-  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -13,9 +12,6 @@ buildPythonPackage rec {
   version = "0.2.0";
   pyproject = true;
 
-  # uses the imp module, upstream says "DO NOT USE"
-  disabled = pythonAtLeast "3.12";
-
   src = fetchPypi {
     pname = "ipython_genutils";
     inherit version;
@@ -25,14 +21,16 @@ buildPythonPackage rec {
   nativeBuildInputs = [ setuptools ];
 
   nativeCheckInputs = [
-    nose
+    pynose
     pytestCheckHook
   ];
 
   preCheck = ''
     substituteInPlace ipython_genutils/tests/test_path.py \
-      --replace "setUp" "setup_method" \
-      --replace "tearDown" "teardown_method"
+      --replace-fail "setUp" "setup_method" \
+      --replace-fail "tearDown" "teardown_method" \
+      --replace-fail "assert_equals" "assert_equal" \
+      --replace-fail "assert_not_equals" "assert_not_equal"
   '';
 
   pythonImportsCheck = [ "ipython_genutils" ];
