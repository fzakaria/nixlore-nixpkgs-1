From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.standard-sunau: init at 3.13.0
Date: Tue, 11 Mar 2025 15:24:46 +0000
Message-ID: <389006.patch.669a349c32f3@nixpkgs.nixlore.dev>
In-Reply-To: <389006@nixpkgs.nixlore.dev>
References: <389006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389006/commits/669a349c32f30f3d7be92efc90036cd76187c9a5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/standard-sunau/default.nix | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/standard-sunau/default.nix

diff --git a/pkgs/development/python-modules/standard-sunau/default.nix b/pkgs/development/python-modules/standard-sunau/default.nix
new file mode 100644
index 000000000000..3185ec199654
--- /dev/null
+++ b/pkgs/development/python-modules/standard-sunau/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  audioop-lts,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "standard-sunau";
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
+  sourceRoot = "${src.name}/sunau";
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    audioop-lts
+  ];
+
+  pythonImportsCheck = [ "sunau" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Standard library sunau redistribution";
+    homepage = "https://github.com/youknowone/python-deadlib/tree/main/sunau";
+    license = lib.licenses.psfl;
+    maintainers = with lib.maintainers; [ GuillaumeDesforges ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f5eb49679725..5d6c07806d4b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15976,6 +15976,8 @@ self: super: with self; {
 
   standard-pipes = if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-pipes { } else null;
 
+  standard-sunau = if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-sunau { } else null;
+
   standard-telnetlib = if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-telnetlib { } else null;
 
   standardwebhooks = callPackage ../development/python-modules/standardwebhooks { };
