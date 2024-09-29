From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.py-ocsf-models: init at 0.1.1
Date: Sun, 29 Sep 2024 21:59:48 +0000
Message-ID: <345373.patch.63306af816bc@nixpkgs.nixlore.dev>
In-Reply-To: <345373@nixpkgs.nixlore.dev>
References: <345373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345373/commits/63306af816bc75c40d783fed2a948ea45fb18b20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCSF models in Python using Pydantic

https://github.com/prowler-cloud/py-ocsf-models
---
 .../python-modules/py-ocsf-models/default.nix | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-ocsf-models/default.nix

diff --git a/pkgs/development/python-modules/py-ocsf-models/default.nix b/pkgs/development/python-modules/py-ocsf-models/default.nix
new file mode 100644
index 000000000000..b98f5228ec06
--- /dev/null
+++ b/pkgs/development/python-modules/py-ocsf-models/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  cryptography,
+  email-validator,
+  fetchFromGitHub,
+  poetry-core,
+  pydantic,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "py-ocsf-models";
+  version = "0.1.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "prowler-cloud";
+    repo = "py-ocsf-models";
+    rev = "refs/tags/${version}";
+    hash = "sha256-NGhlMBNoa8V3vo/z6OBAWqNCSlTyUutiyrTcCe1KF+4=";
+  };
+
+  pythonRelaxDeps = true;
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    cryptography
+    email-validator
+    pydantic
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # Tests are outdated
+  doCheck = false;
+
+  pythonImportsCheck = [ "py_ocsf_models" ];
+
+  meta = {
+    description = "OCSF models in Python using Pydantic";
+    homepage = "https://github.com/prowler-cloud/py-ocsf-models";
+    changelog = "https://github.com/prowler-cloud/py-ocsf-models/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 09fbd6fd81de..e3eceed3df54 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9119,6 +9119,8 @@ self: super: with self; {
 
   py-machineid = callPackage ../development/python-modules/py-machineid { };
 
+  py-ocsf-models = callPackage ../development/python-modules/py-ocsf-models { };
+
   py-opensonic = callPackage ../development/python-modules/py-opensonic { };
 
   py-radix-sr = callPackage ../development/python-modules/py-radix-sr { };
