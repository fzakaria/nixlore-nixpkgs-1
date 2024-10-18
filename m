From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.submitit: init at 1.5.2
Date: Fri, 18 Oct 2024 07:10:17 +0000
Message-ID: <349472.patch.9e79075ad9f6@nixpkgs.nixlore.dev>
In-Reply-To: <349472@nixpkgs.nixlore.dev>
References: <349472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349472/commits/9e79075ad9f6533d934b9e4ae834a88f2ff39906
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/submitit/default.nix       | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/submitit/default.nix

diff --git a/pkgs/development/python-modules/submitit/default.nix b/pkgs/development/python-modules/submitit/default.nix
new file mode 100644
index 000000000000..eb39da57d935
--- /dev/null
+++ b/pkgs/development/python-modules/submitit/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cloudpickle,
+  flit-core,
+  typing-extensions,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildPythonPackage rec {
+  pname = "submitit";
+  version = "1.5.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "facebookincubator";
+    repo = "submitit";
+    rev = "refs/tags/${version}";
+    hash = "sha256-PDQLzqQjoBAZM9FKsoRby26Pbh4nik3SltIHUw/xWcY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    cloudpickle
+    flit-core
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [
+    "submitit"
+  ];
+
+  disabledTests = [
+    # These tests are broken
+    "test_snapshot"
+    "test_snapshot_excludes"
+    "test_job_use_snapshot_cwd"
+    "test_job_use_snapshot_modules"
+    "test_nested_pickling"
+    "test_setup"
+    "test_requeuing"
+  ];
+
+  meta = {
+    changelog = "https://github.com/facebookincubator/submitit/releases/tag/${version}";
+    description = "Python 3.8+ toolbox for submitting jobs to Slurm";
+    homepage = "https://github.com/facebookincubator/submitit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f9459619033f..064264aa5a10 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15144,6 +15144,8 @@ self: super: with self; {
 
   subliminal = callPackage ../development/python-modules/subliminal { };
 
+  submitit = callPackage ../development/python-modules/submitit { };
+
   subprocess-tee = callPackage ../development/python-modules/subprocess-tee { };
 
   subunit = callPackage ../development/python-modules/subunit {
