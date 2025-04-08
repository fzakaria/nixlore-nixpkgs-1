From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.colcon-argcomplete: init at 0.3.3
Date: Tue, 08 Apr 2025 15:29:30 +0000
Message-ID: <397139.patch.7ebc598a9695@nixpkgs.nixlore.dev>
In-Reply-To: <397139@nixpkgs.nixlore.dev>
References: <397139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397139/commits/7ebc598a9695f4aada02c43c07733f9ff537e20a
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../colcon-argcomplete/default.nix            | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon-argcomplete/default.nix

diff --git a/pkgs/development/python-modules/colcon-argcomplete/default.nix b/pkgs/development/python-modules/colcon-argcomplete/default.nix
new file mode 100644
index 000000000000..80a844017cda
--- /dev/null
+++ b/pkgs/development/python-modules/colcon-argcomplete/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  colcon,
+  setuptools,
+  argcomplete,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+buildPythonPackage rec {
+  pname = "colcon-argcomplete";
+  version = "0.3.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-argcomplete";
+    tag = version;
+    hash = "sha256-A6ia9OVZa+DwChVwCmkjvDtUloiFQyqtmhlaApbD7iI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    colcon
+    argcomplete
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  disabledTestPaths = [
+    "test/test_flake8.py"
+    "test/test_spell_check.py"
+  ];
+
+  pythonImportsCheck = [
+    "colcon_argcomplete"
+  ];
+
+  meta = {
+    description = "An extension for colcon-core to provide command line completion using argcomplete";
+    homepage = "https://github.com/colcon/colcon-argcomplete";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1ee20dd64f96..36a168818769 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2663,6 +2663,8 @@ self: super: with self; {
 
   colcon = callPackage ../development/python-modules/colcon { };
 
+  colcon-argcomplete = callPackage ../development/python-modules/colcon-argcomplete { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   collidoscope = callPackage ../development/python-modules/collidoscope { };
