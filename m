From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.paragraphs: init at 1.0.1
Date: Fri, 06 Sep 2024 13:33:47 +0000
Message-ID: <340092.patch.8df6327267a3@nixpkgs.nixlore.dev>
In-Reply-To: <340092@nixpkgs.nixlore.dev>
References: <340092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340092/commits/8df6327267a379035bee5483535a2eeff7162de5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module to incorporate long strings

https://github.com/ShayHill/paragraphs
---
 .../python-modules/paragraphs/default.nix     | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/paragraphs/default.nix

diff --git a/pkgs/development/python-modules/paragraphs/default.nix b/pkgs/development/python-modules/paragraphs/default.nix
new file mode 100644
index 000000000000..d9f79769cdee
--- /dev/null
+++ b/pkgs/development/python-modules/paragraphs/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pythonOlder,
+  setuptools-scm,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "paragraphs";
+  version = "1.0.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "ShayHill";
+    repo = "paragraphs";
+    rev = "refs/tags/${version}";
+    hash = "sha256-u5/oNOCLdvfQVEIEpraeNLjTUoh3eJQ6qSExnkzTmNw=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [
+    "paragraphs"
+  ];
+
+  meta = {
+    description = "Module to incorporate long strings";
+    homepage = "https://github.com/ShayHill/paragraphs";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 49045d27c5b8..195d2e1d9b86 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9526,6 +9526,8 @@ self: super: with self; {
 
   para = callPackage ../development/python-modules/para { };
 
+  paragraphs = callPackage ../development/python-modules/paragraphs { };
+
   param = callPackage ../development/python-modules/param { };
 
   parameter-expansion-patched = callPackage ../development/python-modules/parameter-expansion-patched { };
