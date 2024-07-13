From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.objexplore: init at 1.5.4
Date: Sat, 13 Jul 2024 14:46:10 +0000
Message-ID: <326839.patch.31f7d2af5f69@nixpkgs.nixlore.dev>
In-Reply-To: <326839@nixpkgs.nixlore.dev>
References: <326839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326839/commits/31f7d2af5f692bdd982aea59e8b9d5f71a3c1026
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/objexplore/default.nix     | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/development/python-modules/objexplore/default.nix

diff --git a/pkgs/development/python-modules/objexplore/default.nix b/pkgs/development/python-modules/objexplore/default.nix
new file mode 100644
index 000000000000..189af2fc0515
--- /dev/null
+++ b/pkgs/development/python-modules/objexplore/default.nix
@@ -0,0 +1,62 @@
+{
+  blessed,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pandas,
+  pytestCheckHook,
+  pythonOlder,
+  rich,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "objexplore";
+  version = "1.5.4";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "kylepollina";
+    repo = "objexplore";
+    rev = "v${version}";
+    hash = "sha256-FFQIiip7pk9fQhjGLxMSMakwoXbzaUjXcbQgDX52dnI=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail '==' '>='
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    blessed
+    rich
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pandas
+  ];
+
+  pythonImportsCheck = [
+    "objexplore"
+    "objexplore.cached_object"
+    "objexplore.explorer"
+    "objexplore.filter"
+    "objexplore.help_layout"
+    "objexplore.objexplore"
+    "objexplore.overview"
+    "objexplore.stack"
+    "objexplore.utils"
+  ];
+
+  meta = with lib; {
+    description = "Terminal UI to interactively inspect and explore Python objects";
+    homepage = "https://github.com/kylepollina/objexplore";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pbsds ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 960a53e4f1e0..21f797fae5ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9191,6 +9191,8 @@ self: super: with self; {
 
   objax = callPackage ../development/python-modules/objax { };
 
+  objexplore = callPackage ../development/python-modules/objexplore { };
+
   objsize = callPackage ../development/python-modules/objsize { };
 
   objgraph = callPackage ../development/python-modules/objgraph {
