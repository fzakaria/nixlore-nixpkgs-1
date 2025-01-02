From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.json-api-doc: init at 0.15.0
Date: Thu, 02 Jan 2025 21:26:28 +0000
Message-ID: <370382.patch.84866ae3b1a1@nixpkgs.nixlore.dev>
In-Reply-To: <370382@nixpkgs.nixlore.dev>
References: <370382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370382/commits/84866ae3b1a10ec40eb9c9cebeb167b4d0c66ef1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

JSON API parser returning a simple Python dictionary

https://github.com/julien-duponchelle/json-api-doc
---
 .../python-modules/json-api-doc/default.nix   | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/json-api-doc/default.nix

diff --git a/pkgs/development/python-modules/json-api-doc/default.nix b/pkgs/development/python-modules/json-api-doc/default.nix
new file mode 100644
index 000000000000..ba8b757ed7bd
--- /dev/null
+++ b/pkgs/development/python-modules/json-api-doc/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage rec {
+  pname = "json-api-doc";
+  version = "0.15.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "julien-duponchelle";
+    repo = "json-api-doc";
+    tag = "v${version}";
+    hash = "sha256-r6XduJ2GIr2hGen6hoNIdE3yqPzHJ9xAFOSbMgErsNA=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "'pytest-runner'," ""
+  '';
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "json_api_doc" ];
+
+  meta = {
+    description = "JSON API parser returning a simple Python dictionary";
+    homepage = "https://github.com/julien-duponchelle/json-api-doc";
+    changelog = "https://github.com/julien-duponchelle/json-api-doc/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b60d3574d51a..1617cb1db180 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6691,6 +6691,8 @@ self: super: with self; {
 
   jsonlines = callPackage ../development/python-modules/jsonlines { };
 
+  json-api-doc = callPackage ../development/python-modules/json-api-doc { };
+
   json-logging = callPackage ../development/python-modules/json-logging { };
 
   jsonmerge = callPackage ../development/python-modules/jsonmerge { };
