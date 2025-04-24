From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.csaps: init at 1.3.2
Date: Thu, 24 Apr 2025 15:23:06 +0000
Message-ID: <401477.patch.499ac361bb10@nixpkgs.nixlore.dev>
In-Reply-To: <401477@nixpkgs.nixlore.dev>
References: <401477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401477/commits/499ac361bb102fff6197211149506f5a7f61acf8
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/csaps/default.nix          | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/csaps/default.nix

diff --git a/pkgs/development/python-modules/csaps/default.nix b/pkgs/development/python-modules/csaps/default.nix
new file mode 100644
index 000000000000..96cfc2a8ce58
--- /dev/null
+++ b/pkgs/development/python-modules/csaps/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+
+  poetry-core,
+  setuptools,
+
+  typing-extensions,
+  numpy,
+  scipy,
+}:
+
+buildPythonPackage rec {
+  pname = "csaps";
+  version = "1.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "espdev";
+    repo = "csaps";
+    tag = "v${version}";
+    hash = "sha256-T1B0ta104UKLCUc97RQrvUSFt8ZCn9Y1Qiqo4DKHDsI=";
+  };
+
+  build-system = [
+    poetry-core
+    setuptools
+  ];
+
+  dependencies = [
+    typing-extensions
+    numpy
+    scipy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "csaps" ];
+
+  meta = {
+    description = "Cubic spline approximation (smoothing)";
+    homepage = "https://github.com/espdev/csaps";
+    changelog = "https://github.com/espdev/csaps/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ flokli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a475f5d8798c..166a0639e355 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2964,6 +2964,8 @@ self: super: with self; {
 
   csaf-tool = callPackage ../development/python-modules/csaf-tool { };
 
+  csaps = callPackage ../development/python-modules/csaps { };
+
   cson = callPackage ../development/python-modules/cson { };
 
   csrmesh = callPackage ../development/python-modules/csrmesh { };
