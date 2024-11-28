From: "Ben Wolsieffer" <benwolsieffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.flake8-deprecated: init at 2.2.1
Date: Thu, 28 Nov 2024 16:45:16 +0000
Message-ID: <359892.patch.3bb468326cd3@nixpkgs.nixlore.dev>
In-Reply-To: <359892@nixpkgs.nixlore.dev>
References: <359892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359892/commits/3bb468326cd3abcc225321f7099c95b2281027c1
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flake8-deprecated/default.nix             | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/flake8-deprecated/default.nix

diff --git a/pkgs/development/python-modules/flake8-deprecated/default.nix b/pkgs/development/python-modules/flake8-deprecated/default.nix
new file mode 100644
index 000000000000..df28a68cc467
--- /dev/null
+++ b/pkgs/development/python-modules/flake8-deprecated/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  pythonOlder,
+  fetchPypi,
+  buildPythonPackage,
+  hatchling,
+  flake8,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "flake8-deprecated";
+  version = "2.2.1";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchPypi {
+    pname = "flake8_deprecated";
+    inherit version;
+    hash = "sha256-7pbKAB0coFYfqORvI+LSRgsYqGaWNzyrZE4QKuD/KqI=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ flake8 ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pytestFlagsArray = [ "run_tests.py" ];
+
+  pythonImportsCheck = [ "flake8_deprecated" ];
+
+  meta = with lib; {
+    description = "Flake8 plugin that warns about deprecated method calls";
+    homepage = "https://github.com/gforcada/flake8-deprecated";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ lopsided98 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 314d6c955d2b..1c7f9b24b8a6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4583,6 +4583,8 @@ self: super: with self; {
 
   flake8-debugger = callPackage ../development/python-modules/flake8-debugger { };
 
+  flake8-deprecated = callPackage ../development/python-modules/flake8-deprecated { };
+
   flake8-docstrings = callPackage ../development/python-modules/flake8-docstrings { };
 
   flake8-future-import = callPackage ../development/python-modules/flake8-future-import { };
