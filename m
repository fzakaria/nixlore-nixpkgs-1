From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textual-image: init at 0.8.2
Date: Wed, 26 Mar 2025 10:01:27 +0000
Message-ID: <393357.patch.5336a918dfca@nixpkgs.nixlore.dev>
In-Reply-To: <393357@nixpkgs.nixlore.dev>
References: <393357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393357/commits/5336a918dfcabac3d15a0c04ac9d47f12b31ed72
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/textual-image/default.nix  | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/textual-image/default.nix

diff --git a/pkgs/development/python-modules/textual-image/default.nix b/pkgs/development/python-modules/textual-image/default.nix
new file mode 100644
index 000000000000..9449d2295752
--- /dev/null
+++ b/pkgs/development/python-modules/textual-image/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # dependencies
+  rich,
+
+  # tests
+  pillow,
+  pytestCheckHook,
+
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "textual-image";
+  version = "0.8.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "lnqs";
+    repo = "textual-image";
+    tag = "v${version}";
+    hash = "sha256-ik/zvnxXN5u2jXHfsGsCLnymZZ+IQiixagOJdEMRDlw=";
+  };
+
+  buildInputs = [ setuptools ];
+
+  dependencies = [
+    pillow
+    rich
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "textual_image" ];
+
+  doCheck = false; # tests require [syrupy](https://github.com/syrupy-project/syrupy)
+
+  meta = {
+    description = "Render images in the terminal with Textual and rich";
+    homepage = "https://github.com/lnqs/textual-image/";
+    changelog = "https://github.com/lnqs/textual-image/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ gaelj ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f1d6ddb041a0..bba2f04a224f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17050,6 +17050,8 @@ self: super: with self; {
 
   textual-fastdatatable = callPackage ../development/python-modules/textual-fastdatatable { };
 
+  textual-image = callPackage ../development/python-modules/textual-image { };
+
   textual-serve = callPackage ../development/python-modules/textual-serve { };
 
   textual-slider = callPackage ../development/python-modules/textual-slider { };
