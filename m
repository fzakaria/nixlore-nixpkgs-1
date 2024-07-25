From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.xarray-datatree: init at 0.0.14
Date: Thu, 25 Jul 2024 19:37:16 +0000
Message-ID: <329983.patch.dde60413a872@nixpkgs.nixlore.dev>
In-Reply-To: <329983@nixpkgs.nixlore.dev>
References: <329983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329983/commits/dde60413a8723b1b8bd3afd705eea23cc53ef030
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xarray-datatree/default.nix               | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/xarray-datatree/default.nix

diff --git a/pkgs/development/python-modules/xarray-datatree/default.nix b/pkgs/development/python-modules/xarray-datatree/default.nix
new file mode 100644
index 000000000000..1d99f300cb7b
--- /dev/null
+++ b/pkgs/development/python-modules/xarray-datatree/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  check-manifest,
+  setuptools,
+  setuptools-scm,
+  packaging,
+  pytestCheckHook,
+  xarray,
+  zarr,
+}:
+
+buildPythonPackage rec {
+  pname = "datatree";
+  version = "0.0.14";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "xarray-contrib";
+    repo = "datatree";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-C6+WcHc2+sftJ5Yyh/9TTIHhAEwhAqSsSkaDwtq7J90=";
+  };
+
+  build-system = [
+    check-manifest
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    packaging
+    xarray
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    zarr
+  ];
+
+  pythonImportsCheck = [ "datatree" ];
+
+  disabledTests = [
+    # output formatting issue, likely due to underlying library version difference:
+    "test_diff_node_data"
+  ];
+
+  meta = with lib; {
+    description = "Tree-like hierarchical data structure for xarray";
+    homepage = "https://xarray-datatree.readthedocs.io";
+    changelog = "https://github.com/xarray-contrib/datatree/releases/tag/v${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7c5ac7cbb3fc..bfc66df8da2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17422,6 +17422,8 @@ self: super: with self; {
 
   xarray-dataclasses = callPackage ../development/python-modules/xarray-dataclasses { };
 
+  xarray-datatree = callPackage ../development/python-modules/xarray-datatree { };
+
   xarray-einstats = callPackage ../development/python-modules/xarray-einstats { };
 
   xattr = callPackage ../development/python-modules/xattr { };
