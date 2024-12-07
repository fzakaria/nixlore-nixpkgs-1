From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] python312Packages.pyecharts: init at 2.0.6
Date: Sat, 07 Dec 2024 23:48:13 +0000
Message-ID: <362977.patch.6f46ff88f136@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977/commits/6f46ff88f1364f98f2fe8467d00df0fccfee2f0e
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python Echarts Plotting Library

https://github.com/pyecharts/pyecharts
---
 .../python-modules/pyecharts/default.nix      | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyecharts/default.nix

diff --git a/pkgs/development/python-modules/pyecharts/default.nix b/pkgs/development/python-modules/pyecharts/default.nix
new file mode 100644
index 000000000000..72928f4d32cb
--- /dev/null
+++ b/pkgs/development/python-modules/pyecharts/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  jinja2,
+  numpy,
+  pandas,
+  pillow,
+  prettytable,
+  pytestCheckHook,
+  pythonOlder,
+  requests,
+  setuptools,
+  simplejson,
+}:
+
+buildPythonPackage rec {
+  pname = "pyecharts";
+  version = "2.0.6";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "pyecharts";
+    repo = "pyecharts";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-cD2jtiE2LDKCmhqM+qKYcsZyjDyMDpp8/Bn17csZgqo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    jinja2
+    prettytable
+    simplejson
+  ];
+
+  optional-dependencies = {
+    images = [ pillow ];
+  };
+
+  nativeCheckInputs = [
+    numpy
+    pandas
+    pytestCheckHook
+    requests
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+
+  pythonImportsCheck = [ "pyecharts" ];
+
+  disabledTests = [
+    # Tests require network access
+    "test_render_embed_js"
+    "test_display_javascript_v2"
+    "test_lines3d_base"
+  ];
+
+  meta = {
+    description = "Python Echarts Plotting Library";
+    homepage = "https://github.com/pyecharts/pyecharts";
+    changelog = "https://github.com/pyecharts/pyecharts/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 740ad859827b..51cffee20fae 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11522,6 +11522,8 @@ self: super: with self; {
 
   pyebus = callPackage ../development/python-modules/pyebus { };
 
+  pyecharts = callPackage ../development/python-modules/pyecharts { };
+
   pyechonest = callPackage ../development/python-modules/pyechonest { };
 
   pyeclib = callPackage ../development/python-modules/pyeclib { };
