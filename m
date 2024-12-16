From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.cobble: init at 0.1.4
Date: Mon, 16 Dec 2024 20:13:12 +0000
Message-ID: <365681.patch.c0f482463366@nixpkgs.nixlore.dev>
In-Reply-To: <365681@nixpkgs.nixlore.dev>
References: <365681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365681/commits/c0f482463366418c13a1134d68a75384a9ca42b1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cobble/default.nix         | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/cobble/default.nix

diff --git a/pkgs/development/python-modules/cobble/default.nix b/pkgs/development/python-modules/cobble/default.nix
new file mode 100644
index 000000000000..efdbee174342
--- /dev/null
+++ b/pkgs/development/python-modules/cobble/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  gitUpdater,
+}:
+
+buildPythonPackage rec {
+  pname = "cobble";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mwilliamson";
+    repo = "python-cobble";
+    tag = version;
+    hash = "sha256-xi6cCSUnMYc5Tp6+TQlC9Oo9kpam5C7QGCul/IoTW1k=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "cobble" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [ "tests.py" ];
+
+  disabledTests = [
+    # Broken tests
+    #
+    # left = "Can't instantiate abstract class Evaluator with abstract method visit_add"
+    # right = "Can't instantiate abstract class Evaluator without an implementation for abstract method 'visit_add'"
+    "test_error_if_visitor_is_missing_methods"
+    # left = "Can't instantiate abstract class Evaluator with abstract method visit_literal"
+    # right = "Can't instantiate abstract class Evaluator without an implementation for abstract method 'visit_literal'"
+    "test_sub_sub_classes_are_included_in_abc"
+  ];
+
+  passthru.updateScripts = gitUpdater { };
+
+  meta = {
+    description = "Create Python data objects";
+    homepage = "https://github.com/mwilliamson/python-cobble";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index af7312a53c76..700a02c64aa6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2480,6 +2480,8 @@ self: super: with self; {
 
   coapthon3 = callPackage ../development/python-modules/coapthon3 { };
 
+  cobble = callPackage ../development/python-modules/cobble { };
+
   coconut = callPackage ../development/python-modules/coconut { };
 
   cocotb = callPackage ../development/python-modules/cocotb { };
