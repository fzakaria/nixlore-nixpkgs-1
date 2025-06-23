From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.obsarray: init at 1.1
Date: Mon, 23 Jun 2025 14:21:50 +0000
Message-ID: <419282.patch.93def17bf275@nixpkgs.nixlore.dev>
In-Reply-To: <419282@nixpkgs.nixlore.dev>
References: <419282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419282/commits/93def17bf275aaa9a925ab2fb8197e6c4f145abd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/obsarray/default.nix       | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/obsarray/default.nix

diff --git a/pkgs/development/python-modules/obsarray/default.nix b/pkgs/development/python-modules/obsarray/default.nix
new file mode 100644
index 000000000000..589884f12459
--- /dev/null
+++ b/pkgs/development/python-modules/obsarray/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  comet-maths,
+  netcdf4,
+  xarray,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "obsarray";
+  version = "1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "comet-toolkit";
+    repo = "obsarray";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6cSd7avX6rJRgaUNvoAey73U7z4blNhkEN6gnQz1+WI=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    comet-maths
+    netcdf4
+    xarray
+  ];
+  pythonImportsCheck = [
+    "obsarray"
+  ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Measurement data handling in Python";
+    homepage = "https://obsarray.readthedocs.io/en/latest/";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2a176bbc4687..cee725f8cf34 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12485,6 +12485,8 @@ self: super: with self; {
 
   objsize = callPackage ../development/python-modules/objsize { };
 
+  obsarray = callPackage ../development/python-modules/obsarray { };
+
   obsidian-callouts = callPackage ../development/python-modules/obsidian-callouts { };
 
   obsidian-media = callPackage ../development/python-modules/obsidian-media { };
