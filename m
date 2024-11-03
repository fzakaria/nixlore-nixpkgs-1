From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.trx-python: init at 0.3
Date: Sun, 03 Nov 2024 05:14:42 +0000
Message-ID: <353282.patch.efa2aeebb8ff@nixpkgs.nixlore.dev>
In-Reply-To: <353282@nixpkgs.nixlore.dev>
References: <353282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353282/commits/efa2aeebb8ff4452ffad09b4f328370f2612eebf
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tee-ar-ex/trx-python
---
 .../python-modules/trx-python/default.nix     | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/development/python-modules/trx-python/default.nix

diff --git a/pkgs/development/python-modules/trx-python/default.nix b/pkgs/development/python-modules/trx-python/default.nix
new file mode 100644
index 000000000000..556cf6118ec9
--- /dev/null
+++ b/pkgs/development/python-modules/trx-python/default.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cython,
+  setuptools,
+  setuptools-scm,
+  deepdiff,
+  nibabel,
+  numpy,
+  pytestCheckHook,
+  psutil,
+}:
+
+buildPythonPackage rec {
+  pname = "trx-python";
+  version = "0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "tee-ar-ex";
+    repo = "trx-python";
+    rev = "refs/tags/${version}";
+    hash = "sha256-gKPgP3GJ7QY0Piylk5L0HxnscRCREP1Hm5HZufL2h5g=";
+  };
+
+  build-system = [
+    cython
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    deepdiff
+    nibabel
+    numpy
+  ];
+
+  pythonImportsCheck = [ "trx" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    psutil
+  ];
+
+  preCheck = ''
+    export HOME=$TMPDIR
+  '';
+
+  pytestFlagsArray = [ "trx/tests" ];
+
+  disabledTestPaths = [
+    # access to network
+    "trx/tests/test_memmap.py"
+    "trx/tests/test_io.py"
+  ];
+
+  meta = {
+    description = "Python implementation of the TRX file format";
+    homepage = "https://github.com/tee-ar-ex/trx-python";
+    changelog = "https://github.com/tee-ar-ex/trx-python/releases/tag/${version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e15b48dcb152..c6faf7a1aba5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16081,6 +16081,8 @@ self: super: with self; {
 
   truststore = callPackage ../development/python-modules/truststore { };
 
+  trx-python = callPackage ../development/python-modules/trx-python { };
+
   trytond = callPackage ../development/python-modules/trytond { };
 
   ts1-signatures = callPackage ../development/python-modules/ts1-signatures { };
