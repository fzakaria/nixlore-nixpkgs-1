From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python311Packages.jsonpath-python: init at 1.0.6
Date: Sun, 31 Mar 2024 13:53:52 +0000
Message-ID: <300481.patch.643c4da95ec3@nixpkgs.nixlore.dev>
In-Reply-To: <300481@nixpkgs.nixlore.dev>
References: <300481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300481/commits/643c4da95ec39ea0dc6e03a599b7d67fa16fa61f
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

jsonpath-python: fixes

jsonpath-python: fixes
---
 .../jsonpath-python/default.nix               | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 +++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/jsonpath-python/default.nix

diff --git a/pkgs/development/python-modules/jsonpath-python/default.nix b/pkgs/development/python-modules/jsonpath-python/default.nix
new file mode 100644
index 000000000000..f8ab1c033ac1
--- /dev/null
+++ b/pkgs/development/python-modules/jsonpath-python/default.nix
@@ -0,0 +1,38 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "jsonpath-python";
+  version = "1.0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sean2077";
+    repo = "jsonpath-python";
+    # Latest release is not tagged on github
+    rev = "aead1e4db9890f12fc029ca57b9732aa16c62915";
+    hash = "sha256-q1wjtW1USn88ISYDTnT6DA57WmZeUP25U2zrR8B/Rfk=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [ "jsonpath" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "A more powerful JSONPath implementations in modern python";
+    homepage = "https://github.com/sean2077/jsonpath-python";
+    changelog = "https://github.com/sean2077/jsonpath-python/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ happysalada ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 70ce8d4236de..33ef31d18848 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6071,6 +6071,8 @@ self: super: with self; {
 
   jsonpath-ng = callPackage ../development/python-modules/jsonpath-ng { };
 
+  jsonpath-python = callPackage ../development/python-modules/jsonpath-python { };
+
   jsonpickle = callPackage ../development/python-modules/jsonpickle { };
 
   jsonpointer = callPackage ../development/python-modules/jsonpointer { };
@@ -9912,6 +9914,8 @@ self: super: with self; {
 
   python-ironicclient = callPackage ../development/python-modules/python-ironicclient { };
 
+  python-iso639 = callPackage ../development/python-modules/python-iso639 { };
+
   python-izone = callPackage ../development/python-modules/python-izone { };
 
   python-juicenet = callPackage ../development/python-modules/python-juicenet { };
@@ -16218,6 +16222,8 @@ self: super: with self; {
 
   unstructured = callPackage ../development/python-modules/unstructured { };
 
+  unstructured-client = callPackage ../development/python-modules/unstructured-client { };
+
   unstructured-api-tools = callPackage ../development/python-modules/unstructured-api-tools { };
 
   unstructured-client = callPackage ../development/python-modules/unstructured-client { };
