From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/45] python3Packages.libqcow-python: init at 20240308
Date: Mon, 29 Apr 2024 12:59:49 +0000
Message-ID: <307751.patch.38e04f29e98b@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/38e04f29e98be77f2e4d3edb51b686ccebc03311
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libqcow-python/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/libqcow-python/default.nix

diff --git a/pkgs/development/python-modules/libqcow-python/default.nix b/pkgs/development/python-modules/libqcow-python/default.nix
new file mode 100644
index 000000000000..2c3ac15f7293
--- /dev/null
+++ b/pkgs/development/python-modules/libqcow-python/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+  zlib,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "libqcow-python";
+  version = "20240308";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-6bPjrY0uiJu4nVWklso9lzyoAEMBASeGvLr2H5h5YWU=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ zlib ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyqcow" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libqcow/releases/tag/${version}";
+    description = "Python bindings module for libqcow";
+    downloadPage = "https://github.com/libyal/libqcow/releases";
+    homepage = "https://github.com/libyal/libqcow";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0ad0689c121..5f4c24071719 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6727,6 +6727,8 @@ self: super: with self; {
     (p: p.py)
   ];
 
+  libqcow-python = callPackage ../development/python-modules/libqcow-python { };
+
   libredwg = toPythonModule (pkgs.libredwg.override {
     enablePython = true;
     inherit (self) python libxml2;
