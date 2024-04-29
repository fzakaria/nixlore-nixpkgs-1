From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/45] python3Packages.libesedb-python: init at 20240420
Date: Mon, 29 Apr 2024 12:59:29 +0000
Message-ID: <307751.patch.ca8b9d7821b0@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/ca8b9d7821b0c5c43965a5e2c79bd9ecd7966bcd
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libesedb-python/default.nix               | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libesedb-python/default.nix

diff --git a/pkgs/development/python-modules/libesedb-python/default.nix b/pkgs/development/python-modules/libesedb-python/default.nix
new file mode 100644
index 000000000000..c47797b10899
--- /dev/null
+++ b/pkgs/development/python-modules/libesedb-python/default.nix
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
+  pname = "libesedb-python";
+  version = "20240420";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-RyfQpuPRUfShQQfouOP4zO0QuUZmV8xqhWycf4bX0IE=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyesedb" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libesedb/releases/tag/${version}";
+    description = "Python bindings module for libesedb";
+    homepage = "https://github.com/libyal/libesedb";
+    downloadPage = "https://github.com/libyal/libesedb/releases";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 498d910c2bb4..35436b5a124a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6614,6 +6614,8 @@ self: super: with self; {
     (p: p.py)
   ];
 
+  libesedb-python = callPackage ../development/python-modules/libesedb-python { };
+
   libevdev = callPackage ../development/python-modules/libevdev { };
 
   libfdt = toPythonModule (pkgs.dtc.override {
