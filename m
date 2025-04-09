From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pymodbus-repl: init at 2.0.5
Date: Wed, 09 Apr 2025 23:14:42 +0000
Message-ID: <397518.patch.33e3ab818aa2@nixpkgs.nixlore.dev>
In-Reply-To: <397518@nixpkgs.nixlore.dev>
References: <397518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397518/commits/33e3ab818aa21372fdb74c57db1a1483d9e257f7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymodbus-repl/default.nix  | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymodbus-repl/default.nix

diff --git a/pkgs/development/python-modules/pymodbus-repl/default.nix b/pkgs/development/python-modules/pymodbus-repl/default.nix
new file mode 100644
index 000000000000..be7d58e3a980
--- /dev/null
+++ b/pkgs/development/python-modules/pymodbus-repl/default.nix
@@ -0,0 +1,66 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  doCheck ? false, # cyclic dependency with pymodbus
+  fetchFromGitHub,
+  lib,
+  poetry-core,
+  prompt-toolkit,
+  pygments,
+  pymodbus,
+  pymodbus-repl,
+  pytest-cov-stub,
+  pytestCheckHook,
+  tabulate,
+  typer,
+}:
+
+buildPythonPackage rec {
+  pname = "pymodbus-repl";
+  version = "2.0.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pymodbus-dev";
+    repo = "repl";
+    tag = version;
+    hash = "sha256-jGoYp2nDWMWMX8n0aaG/YP+rQcj2npFbhdy7T1qxByc=";
+  };
+
+  build-system = [ poetry-core ];
+
+  pythonRelaxDeps = [
+    "typer"
+  ];
+
+  dependencies = [
+    aiohttp
+    prompt-toolkit
+    pygments
+    tabulate
+    typer
+  ];
+
+  pythonImportsCheck = [ "pymodbus_repl" ];
+
+  inherit doCheck;
+
+  nativeCheckInputs = [
+    pymodbus
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  passthru.tests = {
+    # currently expected to fail: https://github.com/pymodbus-dev/repl/pull/26
+    pytest = pymodbus-repl.override { doCheck = true; };
+  };
+
+  meta = {
+    changelog = "https://github.com/pymodbus-dev/repl/releases/tag/${src.tag}";
+    description = "REPL client and server for pymodbus";
+    homepage = "https://github.com/pymodbus-dev/repl";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9bd03dc24f39..545b7951fbc3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12637,6 +12637,8 @@ self: super: with self; {
 
   pymodbus = callPackage ../development/python-modules/pymodbus { };
 
+  pymodbus-repl = callPackage ../development/python-modules/pymodbus-repl { };
+
   pymodes = callPackage ../development/python-modules/pymodes { };
 
   pymonctl = callPackage ../development/python-modules/pymonctl { };
