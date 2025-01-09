From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python313Packages.standard-imghdr: init at 3.13.0
Date: Thu, 09 Jan 2025 15:32:58 +0000
Message-ID: <372406.patch.d47fe4915ead@nixpkgs.nixlore.dev>
In-Reply-To: <372406@nixpkgs.nixlore.dev>
References: <372406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372406/commits/d47fe4915ead7d9295980aae5c61e62fe5baf109
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../standard-imghdr/default.nix               | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/standard-imghdr/default.nix

diff --git a/pkgs/development/python-modules/standard-imghdr/default.nix b/pkgs/development/python-modules/standard-imghdr/default.nix
new file mode 100644
index 000000000000..e0b40d72d731
--- /dev/null
+++ b/pkgs/development/python-modules/standard-imghdr/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "standard-imghdr";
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
+  sourceRoot = "${src.name}/imghdr";
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "imghdr" ];
+
+  meta = {
+    description = "Python dead batteries. See PEP 594";
+    homepage = "https://github.com/youknowone/python-deadlib";
+    license = lib.licenses.psfl;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0dfe1d12fb37..64ad3a159d49 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15538,6 +15538,8 @@ self: super: with self; {
 
   standard-chunk = callPackage ../development/python-modules/standard-chunk { };
 
+  standard-imghdr = callPackage ../development/python-modules/standard-imghdr { };
+
   standard-telnetlib = callPackage ../development/python-modules/standard-telnetlib { };
 
   stone = callPackage ../development/python-modules/stone { };
