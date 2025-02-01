From: "Rowan Skewes" <rowan.skewes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.logica: init at 1.3.1415926535897
Date: Sat, 01 Feb 2025 01:00:52 +0000
Message-ID: <378389.patch.62e477981263@nixpkgs.nixlore.dev>
In-Reply-To: <378389@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389/commits/62e477981263284fdc810d61ddf0f7f10da94dc4
X-GitHub-Login: rskew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logica is an open source declarative logic programming language for data manipulation.
---
 pkgs/by-name/lo/logica/package.nix            |  1 +
 .../python-modules/logica/default.nix         | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/lo/logica/package.nix
 create mode 100644 pkgs/development/python-modules/logica/default.nix

diff --git a/pkgs/by-name/lo/logica/package.nix b/pkgs/by-name/lo/logica/package.nix
new file mode 100644
index 000000000000..2d62697fcebd
--- /dev/null
+++ b/pkgs/by-name/lo/logica/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication logica
diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
new file mode 100644
index 000000000000..dd680860cf28
--- /dev/null
+++ b/pkgs/development/python-modules/logica/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  duckdb,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "logica";
+  version = "1.3.1415926535897";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-d5G/juvEOoBupWTneeKt85sPfZIyYYiFIywjwKCroaM=";
+  };
+
+  # setup.py reads the long description from a README the sdist does not ship.
+  postPatch = ''
+    touch logica/README.md
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [ duckdb ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # Upstream's golden-comparison suite (run_all_tests.py) needs the .l sources
+  # and goldens, which the sdist omits, so only the unit tests can run. They
+  # import relative to the package root, e.g. "from common import platonic".
+  preCheck = ''
+    cd logica
+  '';
+
+  enabledTestPaths = [
+    "common/platonic_test.py"
+    "type_inference/research/meta_types_test.py"
+    "type_inference/tests"
+  ];
+
+  disabledTestPaths = [
+    # Needs sqlalchemy and a live PostgreSQL server
+    "type_inference/tests/db_interaction_test.py"
+    # Stale: asserts an edge set that the builder no longer produces. Not part
+    # of upstream's own suite, which never imports type_inference/tests.
+    "type_inference/tests/types_graph_building_test.py"
+  ];
+
+  disabledTests = [
+    # Same staleness as types_graph_building_test.py: the graph these build
+    # comes back empty.
+    "test_one_of_arguments_any"
+    "test_three_predicates"
+  ];
+
+  pythonImportsCheck = [ "logica" ];
+
+  meta = {
+    description = "Declarative logic programming language for data manipulation";
+    homepage = "https://logica.dev/";
+    downloadPage = "https://github.com/evgskv/logica";
+    license = [ lib.licenses.asl20 ];
+    mainProgram = "logica";
+    maintainers = [ lib.maintainers.rskew ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c96c2839b5d9..2fbef29569ef 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9840,6 +9840,8 @@ self: super: with self; {
 
   logic2-automation = callPackage ../development/python-modules/logic2-automation { };
 
+  logica = callPackage ../development/python-modules/logica { };
+
   logical-unification = callPackage ../development/python-modules/logical-unification { };
 
   logilab-common = callPackage ../development/python-modules/logilab/common.nix {
