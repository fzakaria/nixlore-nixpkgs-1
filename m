From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python312Packages.docling-core: init at 2.3.1
Date: Sat, 02 Nov 2024 17:54:04 +0000
Message-ID: <353183.patch.6487438e9980@nixpkgs.nixlore.dev>
In-Reply-To: <353183@nixpkgs.nixlore.dev>
References: <353183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353183/commits/6487438e9980e0228ba1c90161a1c3122c0fb474
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docling-core/default.nix   | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/docling-core/default.nix

diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
new file mode 100644
index 000000000000..b790ca13ab86
--- /dev/null
+++ b/pkgs/development/python-modules/docling-core/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  jsonref,
+  jsonschema,
+  pandas,
+  pillow,
+  pydantic,
+  tabulate,
+  jsondiff,
+  requests,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "docling-core";
+  version = "2.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DS4SD";
+    repo = "docling-core";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-yNsmMAeR1sbZsddpjMFWZy2UAbIWWiZmdW4/lwLvCbM=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    jsonref
+    jsonschema
+    pandas
+    pillow
+    pydantic
+    tabulate
+  ];
+
+  pythonImportsCheck = [
+    "docling_core"
+  ];
+
+  nativeCheckInputs = [
+    jsondiff
+    pytestCheckHook
+    requests
+  ];
+
+  meta = {
+    changelog = "https://github.com/DS4SD/docling-core/blob/${version}/CHANGELOG.md";
+    description = "Python library to define and validate data types in Docling";
+    homepage = "https://github.com/DS4SD/docling-core";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 60307f99fac6..7a36a3dcea9a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3688,6 +3688,8 @@ self: super: with self; {
 
   dockerspawner = callPackage ../development/python-modules/dockerspawner { };
 
+  docling-core = callPackage ../development/python-modules/docling-core { };
+
   docling-ibm-models = callPackage ../development/python-modules/docling-ibm-models { };
 
   docling-parse = callPackage ../development/python-modules/docling-parse {
