From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.autopxd2: init at 2.5.0
Date: Sat, 21 Dec 2024 03:22:18 +0000
Message-ID: <366993.patch.e5230bdd2f1f@nixpkgs.nixlore.dev>
In-Reply-To: <366993@nixpkgs.nixlore.dev>
References: <366993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366993/commits/e5230bdd2f1fa9863f20c9e111356b29f8d40921
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/autopxd2/default.nix       | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/autopxd2/default.nix

diff --git a/pkgs/development/python-modules/autopxd2/default.nix b/pkgs/development/python-modules/autopxd2/default.nix
new file mode 100644
index 000000000000..4b9717679247
--- /dev/null
+++ b/pkgs/development/python-modules/autopxd2/default.nix
@@ -0,0 +1,48 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchPypi,
+  setuptools,
+  pycparser,
+  click,
+  pytestCheckHook,
+  cython,
+}:
+
+buildPythonPackage rec {
+  pname = "python-autopxd2";
+  version = "2.5.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "autopxd2";
+    inherit version;
+    hash = "sha256-uxVWz2LSXWpDYvQFrxlrmxA1XQagyHTfFf4hhaHKOqc=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pycparser
+    click
+    cython
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "test/"
+  ];
+
+  meta = {
+    homepage = "https://github.com/elijahr/python-autopxd2";
+    mainProgram = "autopxd";
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    license = lib.licenses.mit;
+    description = "Generates .pxd files automatically from .h files";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f65417fab994..9ac8095b4c2c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1066,6 +1066,8 @@ self: super: with self; {
 
   autopep8 = callPackage ../development/python-modules/autopep8 { };
 
+  autopxd2 = callPackage ../development/python-modules/autopxd2 { };
+
   autoslot = callPackage ../development/python-modules/autoslot { };
 
   avahi = toPythonModule (pkgs.avahi.override {
