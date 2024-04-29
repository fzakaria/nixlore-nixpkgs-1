From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/45] python3Packages.libvsapm-python: init at 20240226
Date: Mon, 29 Apr 2024 12:59:57 +0000
Message-ID: <307751.patch.c439af897139@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/c439af897139bde3da99a708c239ab5f3d8e8e6b
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libvsapm-python/default.nix               | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libvsapm-python/default.nix

diff --git a/pkgs/development/python-modules/libvsapm-python/default.nix b/pkgs/development/python-modules/libvsapm-python/default.nix
new file mode 100644
index 000000000000..94ab0c435a9c
--- /dev/null
+++ b/pkgs/development/python-modules/libvsapm-python/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "libvsapm-python";
+  version = "20240226";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-hiorYQ3xw6+rBKD0fn2lY2yzPcVxljYcmd13sUfYrkE=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyvsapm" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libvsapm/releases/tag/${version}";
+    description = "Python bindings module for libvsapm";
+    downloadPage = "https://github.com/libyal/libvsapm/releases";
+    homepage = "https://github.com/libyal/libvsapm";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3e27f2bf0d82..0b0ab4c0b57a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6814,6 +6814,8 @@ self: super: with self; {
 
   libvmdk-python = callPackage ../development/python-modules/libvmdk-python { };
 
+  libvsapm-python = callPackage ../development/python-modules/libvsapm-python { };
+
   libxml2 = (toPythonModule (pkgs.libxml2.override {
     pythonSupport = true;
     inherit python;
