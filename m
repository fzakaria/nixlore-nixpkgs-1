From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/45] python3Packages.libfsfat-python: init at 20240220
Date: Mon, 29 Apr 2024 12:59:36 +0000
Message-ID: <307751.patch.a9aeda9813d1@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/a9aeda9813d1d3ecd6a290753886eb9bb14c1d7a
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfsfat-python/default.nix               | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfsfat-python/default.nix

diff --git a/pkgs/development/python-modules/libfsfat-python/default.nix b/pkgs/development/python-modules/libfsfat-python/default.nix
new file mode 100644
index 000000000000..7b2ded16893e
--- /dev/null
+++ b/pkgs/development/python-modules/libfsfat-python/default.nix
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
+  pname = "libfsfat-python";
+  version = "20240220";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-eABliX9tg+AMjbtr0g1BbjZUbgJE+uIljCB7GIMWs2w=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyfsfat" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libfsfat/releases/tag/${version}";
+    description = "Python bindings module for libfsfat";
+    downloadPage = "https://github.com/libyal/libfsfat/releases";
+    homepage = "https://github.com/libyal/libfsfat";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b298e1f66d8a..99ed2b8152a7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6639,6 +6639,8 @@ self: super: with self; {
 
   libfsext-python = callPackage ../development/python-modules/libfsext-python { };
 
+  libfsfat-python = callPackage ../development/python-modules/libfsfat-python { };
+
   libgpiod = callPackage ../development/python-modules/libgpiod {
     inherit (pkgs) libgpiod;
   };
