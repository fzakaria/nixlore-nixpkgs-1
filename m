From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/55] python313Packages.standard-aifc: init at 3.13.0
Date: Fri, 03 Jan 2025 14:30:26 +0000
Message-ID: <370625.patch.4c15259dcfc9@nixpkgs.nixlore.dev>
In-Reply-To: <370625@nixpkgs.nixlore.dev>
References: <370625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370625/commits/4c15259dcfc9bd3c9433af023fc8c13fc840f8c6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/standard-aifc/default.nix  | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/standard-aifc/default.nix

diff --git a/pkgs/development/python-modules/standard-aifc/default.nix b/pkgs/development/python-modules/standard-aifc/default.nix
new file mode 100644
index 000000000000..5ef23d18f82b
--- /dev/null
+++ b/pkgs/development/python-modules/standard-aifc/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  audioop-lts,
+  standard-chunk,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "standard-aifc";
+  version = "3.13.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "youknowone";
+    repo = "python-deadlib";
+    tag = "v${version}";
+    hash = "sha256-vhGFTd1yXL4Frqli5D1GwOatwByDjvcP8sxgkdu6Jqg=";
+  };
+
+  sourceRoot = "${src.name}/aifc";
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    audioop-lts
+    standard-chunk
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [
+    "aifc"
+  ];
+
+  meta = {
+    description = "Standard library aifc redistribution";
+    homepage = "https://github.com/youknowone/python-deadlib/tree/main/aifc";
+    license = lib.licenses.psfl;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f46c9f67ab7d..4f85d83d4a09 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15513,6 +15513,8 @@ self: super: with self; {
 
   stm32loader = callPackage ../development/python-modules/stm32loader { };
 
+  standard-aifc = callPackage ../development/python-modules/standard-aifc { };
+
   standard-chunk = callPackage ../development/python-modules/standard-chunk { };
 
   stone = callPackage ../development/python-modules/stone { };
