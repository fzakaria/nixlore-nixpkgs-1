From: "Evan Richter" <evanjrichter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pyhidra: init at 1.0.2
Date: Tue, 09 Apr 2024 23:15:48 +0000
Message-ID: <302963.patch.ddbf23200f6d@nixpkgs.nixlore.dev>
In-Reply-To: <302963@nixpkgs.nixlore.dev>
References: <302963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302963/commits/ddbf23200f6decbd02a61b9a50a28382cd09b22f
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyhidra/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyhidra/default.nix

diff --git a/pkgs/development/python-modules/pyhidra/default.nix b/pkgs/development/python-modules/pyhidra/default.nix
new file mode 100644
index 000000000000..41ab7b6871b4
--- /dev/null
+++ b/pkgs/development/python-modules/pyhidra/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, python3
+, fetchFromGitHub
+, ghidra
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "pyhidra";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dod-cyber-crime-center";
+    repo = "pyhidra";
+    rev = version;
+    hash = "sha256-YAtQ0jN6+EqKNLDGgvFUf3lB5FR/dDEQ+g/BfUyRhRo=";
+  };
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  propagatedBuildInputs = [
+    python3.pkgs.jpype1
+    python3.pkgs.tkinter
+  ];
+
+  makeWrapperArgs = [
+    "--set GHIDRA_INSTALL_DIR ${ghidra}/lib/ghidra"
+  ];
+
+  pythonImportsCheck = [ "pyhidra" ];
+
+  meta = with lib; {
+    description = "A Python library that provides direct access to the Ghidra API within a native CPython interpreter using jpype";
+    homepage = "https://github.com/dod-cyber-crime-center/pyhidra";
+    changelog = "https://github.com/dod-cyber-crime-center/pyhidra/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ evanrichter ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 472ab96dbd3e..7558ca498558 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9741,6 +9741,8 @@ self: super: with self; {
 
   pyhepmc = callPackage ../development/python-modules/pyhepmc { };
 
+  pyhidra = callPackage ../development/python-modules/pyhidra { };
+
   pyhiveapi = callPackage ../development/python-modules/pyhiveapi { };
 
   pyhumps = callPackage ../development/python-modules/pyhumps { };
