From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/45] python3Packages.libcaes-python: init at 20240413
Date: Mon, 29 Apr 2024 12:59:27 +0000
Message-ID: <307751.patch.020051199ff4@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/020051199ff40564b3af354cdb7ba574951002b5
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libcaes-python/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libcaes-python/default.nix

diff --git a/pkgs/development/python-modules/libcaes-python/default.nix b/pkgs/development/python-modules/libcaes-python/default.nix
new file mode 100644
index 000000000000..9f10abb3bf6b
--- /dev/null
+++ b/pkgs/development/python-modules/libcaes-python/default.nix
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
+  pname = "libcaes-python";
+  version = "20240413";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-L39X0Y65cRAkATLVxS+v32A7VNeVL6uJVOBHENNlDqo=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pycaes" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libcaes/releases/tag/${version}";
+    description = "Python bindings module for libcaes";
+    downloadPage = "https://github.com/libyal/libcaes/releases";
+    homepage = "https://github.com/libyal/libcaes";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ba329f45b76..e06f24b3696d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6590,6 +6590,8 @@ self: super: with self; {
 
   libbde-python = callPackage ../development/python-modules/libbde-python { };
 
+  libcaes-python = callPackage ../development/python-modules/libcaes-python { };
+
   libclang = callPackage ../development/python-modules/libclang { };
 
   libcloud = callPackage ../development/python-modules/libcloud { };
