From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.nested-multipart-parser: init at 1.5.0
Date: Mon, 21 Apr 2025 16:58:51 +0000
Message-ID: <400561.patch.2e1b000da39a@nixpkgs.nixlore.dev>
In-Reply-To: <400561@nixpkgs.nixlore.dev>
References: <400561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400561/commits/2e1b000da39a7f679df51db4b8ef6491ac37ef1b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nested-multipart-parser/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/nested-multipart-parser/default.nix

diff --git a/pkgs/development/python-modules/nested-multipart-parser/default.nix b/pkgs/development/python-modules/nested-multipart-parser/default.nix
new file mode 100644
index 000000000000..d83060194d01
--- /dev/null
+++ b/pkgs/development/python-modules/nested-multipart-parser/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # tests
+  django,
+  djangorestframework,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "nested-multipart-parser";
+  version = "1.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "remigermain";
+    repo = "nested-multipart-parser";
+    tag = version;
+    hash = "sha256-9IGfYb6mVGkoE/6iDg0ap8c+0vrBDKK1DxzLRyfeWOk=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    django
+    djangorestframework
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "nested_multipart_parser"
+  ];
+
+  meta = {
+    changelog = "https://github.com/remigermain/nested-multipart-parser/releases/tag/${src.tag}";
+    description = "Parser for nested data for 'multipart/form'";
+    homepage = "https://github.com/remigermain/nested-multipart-parser";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62fee6cce4f4..1ee20dd64f96 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9747,6 +9747,8 @@ self: super: with self; {
 
   nested-lookup = callPackage ../development/python-modules/nested-lookup { };
 
+  nested-multipart-parser = callPackage ../development/python-modules/nested-multipart-parser { };
+
   nestedtext = callPackage ../development/python-modules/nestedtext { };
 
   netaddr = callPackage ../development/python-modules/netaddr { };
