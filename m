From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackprinter: init at 0.2.12
Date: Thu, 10 Jul 2025 00:33:12 +0000
Message-ID: <423924.patch.6ee60ec750bd@nixpkgs.nixlore.dev>
In-Reply-To: <423924@nixpkgs.nixlore.dev>
References: <423924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423924/commits/6ee60ec750bd1f331a32d99c463048eaa941dcb3
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stackprinter/default.nix   | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/stackprinter/default.nix

diff --git a/pkgs/development/python-modules/stackprinter/default.nix b/pkgs/development/python-modules/stackprinter/default.nix
new file mode 100644
index 000000000000..189cc0ab2641
--- /dev/null
+++ b/pkgs/development/python-modules/stackprinter/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  numpy,
+
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "stackprinter";
+  version = "0.2.12";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cknd";
+    repo = "stackprinter";
+    tag = version;
+    hash = "sha256-Offow68i2Nh65sh5ZowlSdV1SKF2RIfwlRv4z1bCu+k=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "stackprinter"
+    "stackprinter.colorschemes"
+    "stackprinter.extraction"
+    "stackprinter.formatting"
+    "stackprinter.frame_formatting"
+    "stackprinter.prettyprinting"
+    "stackprinter.source_inspection"
+    "stackprinter.tracing"
+    "stackprinter.utils"
+  ];
+
+  meta = {
+    description = "Debugging-friendly exceptions for Python";
+    homepage = "https://github.com/cknd/stackprinter";
+    changelog = "https://github.com/cknd/stackprinter/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ryand56 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 111031fcc16c..ddcd3d922453 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17089,6 +17089,8 @@ self: super: with self; {
 
   stack-data = callPackage ../development/python-modules/stack-data { };
 
+  stackprinter = callPackage ../development/python-modules/stackprinter { };
+
   stamina = callPackage ../development/python-modules/stamina { };
 
   standard-aifc =
