From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylint-odoo: init at 9.3.3
Date: Wed, 13 Mar 2024 09:54:45 +0000
Message-ID: <295564.patch.d05ab5da322f@nixpkgs.nixlore.dev>
In-Reply-To: <295564@nixpkgs.nixlore.dev>
References: <295564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295564/commits/d05ab5da322fe70ef2b3506cf5ab356fae2bbfcd
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moduon MT-1075
---
 .../python-modules/pylint-odoo/default.nix    | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylint-odoo/default.nix

diff --git a/pkgs/development/python-modules/pylint-odoo/default.nix b/pkgs/development/python-modules/pylint-odoo/default.nix
new file mode 100644
index 000000000000..06644f508c03
--- /dev/null
+++ b/pkgs/development/python-modules/pylint-odoo/default.nix
@@ -0,0 +1,44 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pylint-plugin-utils,
+  pytestCheckHook,
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "pylint-odoo";
+  version = "9.3.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "OCA";
+    repo = "pylint-odoo";
+    tag = "v${version}";
+    hash = "sha256-HPai1HQlfHJUHLqEYn4U6qdupJLLrynwtfm7Q8IbRps=";
+  };
+
+  pythonRelaxDeps = [
+    "pylint-plugin-utils"
+    "pylint"
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pylint-plugin-utils
+  ];
+
+  pythonImportsCheck = [ "pylint_odoo" ];
+
+  BUILD_README = true; # Enables more tests
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Odoo plugin for Pylint";
+    homepage = "https://github.com/OCA/pylint-odoo";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ yajo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2d107b7c8784..62ba4e93a29f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12623,6 +12623,8 @@ self: super: with self; {
 
   pylint-flask = callPackage ../development/python-modules/pylint-flask { };
 
+  pylint-odoo = callPackage ../development/python-modules/pylint-odoo { };
+
   pylint-plugin-utils = callPackage ../development/python-modules/pylint-plugin-utils { };
 
   pylint-venv = callPackage ../development/python-modules/pylint-venv { };
