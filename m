From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pylint-quotes: init at 0.2.3
Date: Fri, 12 Jul 2024 10:11:26 +0000
Message-ID: <326521.patch.c037e6136cbb@nixpkgs.nixlore.dev>
In-Reply-To: <326521@nixpkgs.nixlore.dev>
References: <326521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326521/commits/c037e6136cbb65d50c6bf78bd0d239c6dadfd6bc
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylint-quotes/default.nix  | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylint-quotes/default.nix

diff --git a/pkgs/development/python-modules/pylint-quotes/default.nix b/pkgs/development/python-modules/pylint-quotes/default.nix
new file mode 100644
index 000000000000..c90f199a79b9
--- /dev/null
+++ b/pkgs/development/python-modules/pylint-quotes/default.nix
@@ -0,0 +1,34 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, wheel
+, pylint
+}:
+
+buildPythonPackage rec {
+  pname = "pylint-quotes";
+  version = "0.2.3";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-LWuz+ooaha86+KDKh1pxmsW823NcRXVihGmdgJwQnJU=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+    wheel
+  ];
+
+  propagatedBuildInputs = [
+    pylint
+  ];
+
+  meta = {
+    description = "Quote consistency checker for PyLint";
+    homepage = "https://pypi.org/project/pylint-quotes/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ByteSudoer ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3e6066cf77d..137d9950ad0b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11473,6 +11473,8 @@ self: super: with self; {
 
   pylint-plugin-utils = callPackage ../development/python-modules/pylint-plugin-utils { };
 
+  pylint-quotes = callPackage ../development/python-modules/pylint-quotes { };
+
   pylint-venv = callPackage ../development/python-modules/pylint-venv { };
 
   pylion = callPackage ../development/python-modules/pylion { };
