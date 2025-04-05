From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colcon: init at 0.19.0
Date: Sat, 05 Apr 2025 18:41:08 +0000
Message-ID: <396406.patch.e4652a2e4730@nixpkgs.nixlore.dev>
In-Reply-To: <396406@nixpkgs.nixlore.dev>
References: <396406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396406/commits/e4652a2e47305570c9a9bc4a60d349f1babb905a
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added colcon package declaration

added colcon package pointer allocation to python-packages.nix toplevel file

addressed mentioned review requests

removed no longer dependencies

removed pytest-cov

resolved review requests

autoformatting

addressed review request as mentioned
---
 .../python-modules/colcon/default.nix         | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/colcon/default.nix

diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
new file mode 100644
index 000000000000..49df0f0c6e66
--- /dev/null
+++ b/pkgs/development/python-modules/colcon/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  python-dateutil,
+  pyyaml,
+  empy,
+  distlib,
+  packaging,
+}:
+buildPythonPackage rec {
+  pname = "colcon-core";
+  version = "0.19.0";
+  src = fetchFromGitHub {
+    owner = "colcon";
+    repo = "colcon-core";
+    tag = version;
+    hash = "sha256-R/TVHPT305PwaVSisP0TtbgjCFBwCZkXOAgkYhCKpyY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    python-dateutil
+    pyyaml
+    empy
+    distlib
+    packaging
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # Skip the linter and spell check tests that require additional dependencies
+  pytestFlagsArray = [
+    "--ignore=test/test_flake8.py"
+    "--ignore=test/test_spell_check.py"
+  ];
+
+  pythonImportsCheck = [ "colcon_core" ];
+
+  meta = with lib; {
+    description = "Command line tool to build sets of software packages";
+    homepage = "https://github.com/colcon/colcon-core";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ guelakais ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b82934d8f7d..0c1d45355294 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2649,6 +2649,8 @@ self: super: with self; {
 
   colbert-ai = callPackage ../development/python-modules/colbert-ai { };
 
+  colcon = callPackage ../development/python-modules/colcon { };
+
   collections-extended = callPackage ../development/python-modules/collections-extended { };
 
   collidoscope = callPackage ../development/python-modules/collidoscope { };
