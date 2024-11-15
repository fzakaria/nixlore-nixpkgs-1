From: "Silvio Ankermann" <silvio.ankermann@cloudandheat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.kubernetes-validate: init at 1.31.0
Date: Fri, 15 Nov 2024 13:21:26 +0000
Message-ID: <356174.patch.720170e06206@nixpkgs.nixlore.dev>
In-Reply-To: <356174@nixpkgs.nixlore.dev>
References: <356174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356174/commits/720170e062060800c5dce640aeb8af034e8fce2b
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ku/kubernetes-validate/package.nix        |  4 ++
 .../ku/kubernetes-validate/unwrapped.nix      | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ku/kubernetes-validate/package.nix
 create mode 100644 pkgs/by-name/ku/kubernetes-validate/unwrapped.nix

diff --git a/pkgs/by-name/ku/kubernetes-validate/package.nix b/pkgs/by-name/ku/kubernetes-validate/package.nix
new file mode 100644
index 000000000000..39a609259a14
--- /dev/null
+++ b/pkgs/by-name/ku/kubernetes-validate/package.nix
@@ -0,0 +1,4 @@
+{
+  python3Packages,
+}:
+python3Packages.toPythonApplication python3Packages.kubernetes-validate
diff --git a/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix b/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
new file mode 100644
index 000000000000..6f3cd6d0fa44
--- /dev/null
+++ b/pkgs/by-name/ku/kubernetes-validate/unwrapped.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  importlib-resources,
+  jsonschema,
+  packaging,
+  pyyaml,
+  referencing,
+  typing-extensions,
+  pytestCheckHook,
+  versionCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "kubernetes-validate";
+  version = "1.31.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "willthames";
+    repo = "kubernetes-validate";
+    tag = "v${version}";
+    hash = "sha256-vxsftuipw0rHQIngxKlPHwBIW+rYAjfnEEaJDKmPyfQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    importlib-resources
+    jsonschema
+    packaging
+    pyyaml
+    referencing
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+
+  pythonImportsCheck = [ "kubernetes_validate" ];
+
+  meta = {
+    description = "Module to validate Kubernetes resource definitions against the declared Kubernetes schemas";
+    homepage = "https://github.com/willthames/kubernetes-validate";
+    changelog = "https://github.com/willthames/kubernetes-validate/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ lykos153 ];
+    mainProgram = "kubernetes-validate";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85ac3492daa4..68997b2ec846 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7224,6 +7224,8 @@ self: super: with self; {
 
   kubernetes-asyncio = callPackage ../development/python-modules/kubernetes-asyncio { };
 
+  kubernetes-validate = callPackage ../by-name/ku/kubernetes-validate/unwrapped.nix { };
+
   kurbopy = callPackage ../development/python-modules/kurbopy { };
 
   l18n = callPackage ../development/python-modules/l18n { };
