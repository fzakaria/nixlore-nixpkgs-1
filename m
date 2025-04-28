From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python313Packages.pretty-print-directory: init at 0.1.3
Date: Mon, 28 Apr 2025 19:48:40 +0000
Message-ID: <402605.patch.aaab790062be@nixpkgs.nixlore.dev>
In-Reply-To: <402605@nixpkgs.nixlore.dev>
References: <402605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402605/commits/aaab790062bef652cf956a7e136bd4bcc051e928
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pretty-print-directory/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pretty-print-directory/default.nix

diff --git a/pkgs/development/python-modules/pretty-print-directory/default.nix b/pkgs/development/python-modules/pretty-print-directory/default.nix
new file mode 100644
index 000000000000..2088186fa534
--- /dev/null
+++ b/pkgs/development/python-modules/pretty-print-directory/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage rec {
+  pname = "pretty-print-directory";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mmcdermott";
+    repo = "pretty-print-directory";
+    tag = version;
+    hash = "sha256-nX6xc9CaVur3zpaYLNXr+s34zFnYVU/ptIgucfo8nQQ=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  pytestFlagsArray = [ "tests" ];
+
+  pythonImportsCheck = [
+    "pretty_print_directory"
+  ];
+
+  meta = {
+    description = "Simple utility to pretty-print the contents of a directory";
+    homepage = "https://github.com/mmcdermott/pretty-print-directory";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86f9a4a072d3..b5b17f90e81e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12166,6 +12166,8 @@ self: super: with self; {
 
   pretty-errors = callPackage ../development/python-modules/pretty-errors { };
 
+  pretty-print-directory = callPackage ../development/python-modules/pretty-print-directory { };
+
   prettytable = callPackage ../development/python-modules/prettytable { };
 
   primecountpy = callPackage ../development/python-modules/primecountpy { };
