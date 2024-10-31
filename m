From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.saiph: init at version 2.0.3
Date: Thu, 31 Oct 2024 20:43:27 +0000
Message-ID: <352710.patch.774303d82777@nixpkgs.nixlore.dev>
In-Reply-To: <352710@nixpkgs.nixlore.dev>
References: <352710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352710/commits/774303d8277714c553d10444c707a9ac09d9d014
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/saiph/default.nix          | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/saiph/default.nix

diff --git a/pkgs/development/python-modules/saiph/default.nix b/pkgs/development/python-modules/saiph/default.nix
new file mode 100644
index 000000000000..db2628231ca0
--- /dev/null
+++ b/pkgs/development/python-modules/saiph/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  poetry-core,
+  fetchFromGitHub,
+  pytestCheckHook,
+  doubles,
+  msgspec,
+  numpy,
+  pandas,
+  pydantic,
+  scikit-learn,
+  scipy,
+  toolz,
+}:
+
+buildPythonPackage rec {
+  pname = "saiph";
+  version = "2.0.3";
+
+  src = fetchFromGitHub {
+    owner = "octopize";
+    repo = "saiph";
+    tag = "saiph-v${version}";
+    hash = "sha256-8AbV3kjPxjZo28CgahfbdNl9+ESWOfUt8YT+mWwbo5Q=";
+  };
+
+  pyproject = true;
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    doubles
+    msgspec
+    numpy
+    pandas
+    pydantic
+    scikit-learn
+    scipy
+    toolz
+  ];
+
+  # No need for benchmarks
+  disabledTests = [
+    "benchmark_test.py"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonRelaxDeps = true;
+
+  pythonImportsCheck = [
+    "saiph"
+  ];
+
+  meta = {
+    description = "Package enabling to project data";
+    homepage = "https://github.com/octopize/saiph";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ b-rodrigues ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0fa2df7e9269..8289d0849653 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16293,6 +16293,8 @@ self: super: with self; {
 
   sagemaker-mlflow = callPackage ../development/python-modules/sagemaker-mlflow { };
 
+  saiph = callPackage ../development/python-modules/saiph { };
+
   salib = callPackage ../development/python-modules/salib { };
 
   salmon-mail = callPackage ../development/python-modules/salmon-mail { };
