From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyyaml-ft: init at 7.0.1
Date: Wed, 28 May 2025 16:50:19 +0000
Message-ID: <411796.patch.bdcf7778484e@nixpkgs.nixlore.dev>
In-Reply-To: <411796@nixpkgs.nixlore.dev>
References: <411796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411796/commits/bdcf7778484e884a7e908f6ec428e3c888774aac
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyyaml-ft/default.nix      | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyyaml-ft/default.nix

diff --git a/pkgs/development/python-modules/pyyaml-ft/default.nix b/pkgs/development/python-modules/pyyaml-ft/default.nix
new file mode 100644
index 000000000000..5106be721f67
--- /dev/null
+++ b/pkgs/development/python-modules/pyyaml-ft/default.nix
@@ -0,0 +1,44 @@
+{
+  buildPythonPackage,
+  cython,
+  fetchFromGitHub,
+  lib,
+  libyaml,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pyyaml";
+  version = "7.0.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.13";
+
+  src = fetchFromGitHub {
+    owner = "Quansight-Labs";
+    repo = "pyyaml-ft";
+    tag = "v${version}";
+    hash = "sha256-hmHozVmqQuS+NqRN2SSEqNCemyKcBM19elhka4GykE0=";
+  };
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  buildInputs = [ libyaml ];
+
+  pythonImportsCheck = [ "yaml" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    changelog = "https://github.com/Quansight-Labs/pyyaml-ft/blob/${src.tag}/CHANGES";
+    description = "YAML parser and emitter for Python with support for free-threading";
+    homepage = "https://github.com/Quansight-Labs/pyyaml-ft";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fbd80431a5b1..68ec7d508c8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14682,6 +14682,8 @@ self: super: with self; {
 
   pyyaml-env-tag = callPackage ../development/python-modules/pyyaml-env-tag { };
 
+  pyyaml-ft = callPackage ../development/python-modules/pyyaml-ft { };
+
   pyyaml-include = callPackage ../development/python-modules/pyyaml-include { };
 
   pyyardian = callPackage ../development/python-modules/pyyardian { };
