From: "cy" <cy@cy7.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyghidra: init at 2.1.0
Date: Wed, 28 May 2025 21:44:09 +0000
Message-ID: <411904.patch.ffc18b08085f@nixpkgs.nixlore.dev>
In-Reply-To: <411904@nixpkgs.nixlore.dev>
References: <411904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411904/commits/ffc18b08085fd904079e17611f93227733dca4aa
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyghidra/default.nix       | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyghidra/default.nix

diff --git a/pkgs/development/python-modules/pyghidra/default.nix b/pkgs/development/python-modules/pyghidra/default.nix
new file mode 100644
index 000000000000..2565c00a40a8
--- /dev/null
+++ b/pkgs/development/python-modules/pyghidra/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  jpype1,
+  pythonOlder,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pyghidra";
+  version = "2.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Ql9aJmh2uR2XqtmhfaaoXjg+ow46McLwUInegplGr7A=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ jpype1 ];
+
+  pythonImportsCheck = [ "pyghidra" ];
+
+  meta = with lib; {
+    description = "Enables Ghidra GUI and headless Ghidra to run scripts written in native CPython 3, as well as interact with the Ghidra GUI through a builtin-REPL";
+    homepage = "https://github.com/NationalSecurityAgency/ghidra/tree/master/Ghidra/Features/PyGhidra";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ cything ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 624586dabd2d..e6cae320db59 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12421,6 +12421,8 @@ self: super: with self; {
 
   pygetwindow = callPackage ../development/python-modules/pygetwindow { };
 
+  pyghidra = callPackage ../development/python-modules/pyghidra { };
+
   pyghmi = callPackage ../development/python-modules/pyghmi { };
 
   pygit2 = callPackage ../development/python-modules/pygit2 { };
