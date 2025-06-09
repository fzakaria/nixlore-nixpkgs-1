From: =?utf-8?q?Anders_Christiansen_S=C3=B8rby?= <anders@sorby.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.diastatic-malt: init at 2.15.2
Date: Mon, 09 Jun 2025 16:35:42 +0000
Message-ID: <415364.patch.736a81024deb@nixpkgs.nixlore.dev>
In-Reply-To: <415364@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364/commits/736a81024deba5dd2ec081ddb560feaff2ba14ff
X-GitHub-Login: Anderssorby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/diastatic-malt/default.nix | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/diastatic-malt/default.nix

diff --git a/pkgs/development/python-modules/diastatic-malt/default.nix b/pkgs/development/python-modules/diastatic-malt/default.nix
new file mode 100644
index 000000000000..6b687814d9e1
--- /dev/null
+++ b/pkgs/development/python-modules/diastatic-malt/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  # dependencies
+  astunparse,
+  gast,
+  termcolor,
+  # test
+  # pytestCheckHook,
+  numpy,
+  tensorflow,
+  importlib-resources,
+  importlib-metadata,
+}:
+
+buildPythonPackage rec {
+  pname = "diastatic-malt";
+  version = "2.15.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PennyLaneAI";
+    repo = "diastatic-malt";
+    tag = "v${version}";
+    hash = "sha256-2lQZZWE4DtdeVPOTMLJgEZweYpr95ztswPNf2AH9VDA=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    astunparse
+    gast
+    termcolor
+  ];
+
+  pythonImportsCheck = [ "malt" ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [
+    # pytest tests depends on deprecated imp library and are therefore broken
+    # pytestCheckHook
+    numpy
+    tensorflow
+    importlib-resources
+    importlib-metadata
+  ];
+
+  meta = {
+    homepage = "https://github.com/PennyLaneAI/diastatic-malt";
+    description = "Source-to-source transformations and operator overloading";
+    teams = [ lib.teams.quantum ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 179b7e4865ef..47b65cef6df2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3807,6 +3807,8 @@ self: super: with self; {
 
   diagrams = callPackage ../development/python-modules/diagrams { };
 
+  diastatic-malt = callPackage ../development/python-modules/diastatic-malt { };
+
   diceware = callPackage ../development/python-modules/diceware { };
 
   dicom-numpy = callPackage ../development/python-modules/dicom-numpy { };
