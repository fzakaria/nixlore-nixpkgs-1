From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/45] python3Packages.libfwsi-python: init at 20240423
Date: Mon, 29 Apr 2024 12:59:42 +0000
Message-ID: <307751.patch.0a9c3e9320f8@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/0a9c3e9320f85f14b65561fb6f8bf9f8954df902
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libfwsi-python/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfwsi-python/default.nix

diff --git a/pkgs/development/python-modules/libfwsi-python/default.nix b/pkgs/development/python-modules/libfwsi-python/default.nix
new file mode 100644
index 000000000000..4deb47833c5f
--- /dev/null
+++ b/pkgs/development/python-modules/libfwsi-python/default.nix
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
+  pname = "libfwsi-python";
+  version = "20240423";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-2lgCmNhsSr8uD4Ed5scw+BWSxhxCt+d/jyrwZSVaKEM=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyfwsi" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libfwsi/releases/tag/${version}";
+    description = "Python bindings module for libfwsi";
+    downloadPage = "https://github.com/libyal/libfwsi/releases";
+    homepage = "https://github.com/libyal/libfwsi";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 469a611171f8..74037253e39d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6651,6 +6651,8 @@ self: super: with self; {
 
   libfwnt-python = callPackage ../development/python-modules/libfwnt-python { };
 
+  libfwsi-python = callPackage ../development/python-modules/libfwsi-python { };
+
   libgpiod = callPackage ../development/python-modules/libgpiod {
     inherit (pkgs) libgpiod;
   };
