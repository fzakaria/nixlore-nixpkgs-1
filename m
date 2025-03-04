From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] python3Packages.py-deiviceid: init at 0.1.0
Date: Tue, 04 Mar 2025 07:32:24 +0000
Message-ID: <386935.patch.2c5edad712b9@nixpkgs.nixlore.dev>
In-Reply-To: <386935@nixpkgs.nixlore.dev>
References: <386935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386935/commits/2c5edad712b9c5c032c4530a87a1ee02258569ea
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../python-modules/py-deviceid/default.nix    | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/py-deviceid/default.nix

diff --git a/pkgs/development/python-modules/py-deviceid/default.nix b/pkgs/development/python-modules/py-deviceid/default.nix
new file mode 100644
index 000000000000..ce71dd84ec0b
--- /dev/null
+++ b/pkgs/development/python-modules/py-deviceid/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "py-deviceid";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "py_deviceid";
+    inherit version;
+    hash = "sha256-RZBA/eCyhWPjx1//2Y8zPhmZ5BzEoNCYc+AFC9UNkEk=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "deviceid"
+  ];
+
+  meta = {
+    description = "A simple library to get or create a unique device id for a device in Python";
+    homepage = "https://pypi.org/project/py-deviceid/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ katexochen ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86e10a672255..5aaa3d98ff60 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10740,6 +10740,8 @@ self: super: with self; {
 
   proxy-db = callPackage ../development/python-modules/proxy-db { };
 
+  py-deviceid = callPackage ../development/python-modules/py-deviceid { };
+
   py-nextbusnext = callPackage ../development/python-modules/py-nextbusnext { };
 
   py65 = callPackage ../development/python-modules/py65 { };
