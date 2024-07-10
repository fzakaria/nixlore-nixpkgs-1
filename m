From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dendropy: 4.5.1 -> 5.0.2
Date: Wed, 10 Jul 2024 21:53:16 +0000
Message-ID: <326199.patch.0c288176f849@nixpkgs.nixlore.dev>
In-Reply-To: <326199@nixpkgs.nixlore.dev>
References: <326199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326199/commits/0c288176f8494d7c37279cecdbf3c544236dde97
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dendropy/default.nix       | 53 +++++++++++--------
 1 file changed, 31 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/dendropy/default.nix b/pkgs/development/python-modules/dendropy/default.nix
index f17acbdc4b95..8cc15b7210c7 100644
--- a/pkgs/development/python-modules/dendropy/default.nix
+++ b/pkgs/development/python-modules/dendropy/default.nix
@@ -1,45 +1,54 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
   pythonOlder,
+  nix-update-script,
+  setuptools,
+  paup,
+  paupIntegration ? false,
 }:
 
+let
+  paupPath = if paupIntegration then lib.getExe paup else "NONE";
+in
 buildPythonPackage rec {
   pname = "dendropy";
-  version = "4.5.1";
-  format = "setuptools";
+  version = "5.0.2";
 
-  disabled = pythonOlder "3.7";
+  pyproject = true;
+  build-system = [ setuptools ];
 
   src = fetchFromGitHub {
     owner = "jeetsukumaran";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-FP0+fJkkFtSysPxoHXjyMgF8pPin7aRyzmHe9bH8LlM=";
+    repo = "dendropy";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-OiFei/6226FDtL4w1XrXL2OVn3/hfQwnIhTzM4OneKc=";
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace '["pytest-runner"],' '[],'
+
+    substituteInPlace src/dendropy/interop/paup.py \
+      --replace 'PAUP_PATH = os.environ.get(metavar.DENDROPY_PAUP_PATH_ENVAR, "paup")' 'PAUP_PATH = os.environ.get(metavar.DENDROPY_PAUP_PATH_ENVAR, "${paupPath}")'
+  '';
 
-  disabledTests = [
-    # FileNotFoundError: [Errno 2] No such file or directory: 'paup'
-    "test_basic_split_count_with_incorrect_rootings_raises_error"
-    "test_basic_split_count_with_incorrect_weight_treatment_raises_error"
-    "test_basic_split_counting_under_different_rootings"
-    "test_group1"
-    # AssertionError: 6 != 5
-    "test_by_num_lineages"
-    # AttributeError: module 'collections' has no attribute 'Iterable'
-    "test_findall_multiple"
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "dendropy" ];
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Python library for phylogenetic computing";
-    homepage = "https://dendropy.org/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ unode ];
+    homepage = "https://jeetsukumaran.github.io/DendroPy/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      unode
+      pandapip1
+    ];
   };
 }
