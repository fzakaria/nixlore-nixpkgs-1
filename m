From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] python312Packages.svgdigitizer: init at 0.12.6
Date: Tue, 08 Jul 2025 12:42:04 +0000
Message-ID: <423464.patch.bc40ea87d49c@nixpkgs.nixlore.dev>
In-Reply-To: <423464@nixpkgs.nixlore.dev>
References: <423464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423464/commits/bc40ea87d49c8df046b91e44b6f199d12bfc079e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/svgdigitizer/default.nix   | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/svgdigitizer/default.nix

diff --git a/pkgs/development/python-modules/svgdigitizer/default.nix b/pkgs/development/python-modules/svgdigitizer/default.nix
new file mode 100644
index 000000000000..e94e7e0e7a96
--- /dev/null
+++ b/pkgs/development/python-modules/svgdigitizer/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  astropy,
+  click,
+  frictionless,
+  matplotlib,
+  mergedeep,
+  pandas,
+  pillow,
+  pybtex,
+  pymupdf,
+  pyyaml,
+  scipy,
+  svg-path,
+  svgpathtools,
+  svgwrite,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "svgdigitizer";
+  version = "0.12.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "echemdb";
+    repo = "svgdigitizer";
+    tag = version;
+    hash = "sha256-aodPjms92+/6bbheIs/8w+M4T+mfw5PWf1dsxFuojwA=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    astropy
+    click
+    frictionless
+    matplotlib
+    mergedeep
+    pandas
+    pillow
+    pybtex
+    pymupdf
+    pyyaml
+    scipy
+    svg-path
+    svgpathtools
+    svgwrite
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+  pytestFlags = [
+    "--doctest-modules"
+    "svgdigitizer"
+  ];
+
+  pythonImportsCheck = [
+    "svgdigitizer"
+  ];
+
+  meta = {
+    description = "(x,y) Data Points from SVG files";
+    homepage = "https://github.com/echemdb/svgdigitizer";
+    changelog = "https://github.com/echemdb/svgdigitizer/blob/${src.rev}/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bbd73abf9545..53831ece72e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17354,6 +17354,8 @@ self: super: with self; {
 
   svg2tikz = callPackage ../development/python-modules/svg2tikz { };
 
+  svgdigitizer = callPackage ../development/python-modules/svgdigitizer { };
+
   svgelements = callPackage ../development/python-modules/svgelements { };
 
   svglib = callPackage ../development/python-modules/svglib { };
