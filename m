From: "Jack Leightcap" <jack@leightcap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.vunit-hdl: init at 4.7.0
Date: Wed, 21 Aug 2024 03:04:51 +0000
Message-ID: <336227.patch.72a4e51b59e8@nixpkgs.nixlore.dev>
In-Reply-To: <336227@nixpkgs.nixlore.dev>
References: <336227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336227/commits/72a4e51b59e82db222c1cff90e9f54628e1ee9bf
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Jack Leightcap <jack@leightcap.com>
Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 .../python-modules/vunit-hdl/default.nix      | 53 +++++++++++++++++++
 .../vunit-hdl/setuptools-relax-deps.patch     | 14 +++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/vunit-hdl/default.nix
 create mode 100644 pkgs/development/python-modules/vunit-hdl/setuptools-relax-deps.patch

diff --git a/pkgs/development/python-modules/vunit-hdl/default.nix b/pkgs/development/python-modules/vunit-hdl/default.nix
new file mode 100644
index 000000000000..a12d7e00ce47
--- /dev/null
+++ b/pkgs/development/python-modules/vunit-hdl/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  pytestCheckHook,
+  setuptools-scm,
+  colorama,
+  ghdl,
+}:
+buildPythonPackage rec {
+  pname = "vunit-hdl";
+  version = "4.7.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    pname = "vunit_hdl";
+    inherit version;
+    hash = "sha256-ol+5kbq9LqhRlm4NvcX02PZJqz5lDjASmDsp/V0Y8i0=";
+  };
+
+  patches = [ ./setuptools-relax-deps.patch ];
+
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [ colorama ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    ghdl
+  ];
+
+  disabledTestPaths = [
+    # non-functional tests
+    "tests/lint"
+    # hard-coded test regexes against outdated `ghdl --version` output, "mcode backend" now "mcode JIT backend"
+    "tests/acceptance"
+  ];
+
+  pythonImportsCheck = [ "vunit" ];
+
+  meta = with lib; {
+    homepage = "http://vunit.github.io/";
+    description = "Unit testing framework for VHDL/SystemVerilog";
+    changelog = "https://github.com/VUnit/vunit/releases/tag/v${version}";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ jleightcap ];
+  };
+}
diff --git a/pkgs/development/python-modules/vunit-hdl/setuptools-relax-deps.patch b/pkgs/development/python-modules/vunit-hdl/setuptools-relax-deps.patch
new file mode 100644
index 000000000000..16b52c78c6f4
--- /dev/null
+++ b/pkgs/development/python-modules/vunit-hdl/setuptools-relax-deps.patch
@@ -0,0 +1,14 @@
+diff --git a/pyproject.toml b/pyproject.toml
+index a2bf31cd..c9ed8aff 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,7 +1,7 @@
+ [build-system]
+ requires = [
+-    "setuptools >= 35.0.2",
+-    "setuptools_scm >= 2.0.0, <3"
++    "setuptools",
++    "setuptools_scm"
+ ]
+ build-backend = "setuptools.build_meta"
+ 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index adf16544281c..d0f1e62cecdd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17377,6 +17377,8 @@ self: super: with self; {
 
   vulture = callPackage ../development/python-modules/vulture { };
 
+  vunit-hdl = callPackage ../development/python-modules/vunit-hdl { };
+
   vxi11 = callPackage ../development/python-modules/vxi11 { };
 
   vyper = callPackage ../development/compilers/vyper { };
