From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python312Packages.svgpathtools: init at 1.7.1
Date: Tue, 08 Jul 2025 12:42:03 +0000
Message-ID: <423464.patch.9b7323641ebf@nixpkgs.nixlore.dev>
In-Reply-To: <423464@nixpkgs.nixlore.dev>
References: <423464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423464/commits/9b7323641ebf266b26cce717ffd9b3ea63548eb9
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/svgpathtools/default.nix   | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/svgpathtools/default.nix

diff --git a/pkgs/development/python-modules/svgpathtools/default.nix b/pkgs/development/python-modules/svgpathtools/default.nix
new file mode 100644
index 000000000000..abd043fed018
--- /dev/null
+++ b/pkgs/development/python-modules/svgpathtools/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  numpy,
+  scipy,
+  svgwrite,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "svgpathtools";
+  version = "1.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mathandy";
+    repo = "svgpathtools";
+    tag = "v${version}";
+    hash = "sha256-SzYssDJ+uGb5zXZ16XaMCvIPF8BKJ4VVI/gUghz1IyA=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+    svgwrite
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "svgpathtools"
+  ];
+
+  meta = {
+    description = "A collection of tools for manipulating and analyzing SVG Path objects and Bezier curves";
+    homepage = "https://github.com/mathandy/svgpathtools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a5fa59e59dc..bbd73abf9545 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17358,6 +17358,8 @@ self: super: with self; {
 
   svglib = callPackage ../development/python-modules/svglib { };
 
+  svgpathtools = callPackage ../development/python-modules/svgpathtools { };
+
   svgutils = callPackage ../development/python-modules/svgutils { };
 
   svgwrite = callPackage ../development/python-modules/svgwrite { };
