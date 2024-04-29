From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/45] python3Packages.libevt-python: init at 20240421
Date: Mon, 29 Apr 2024 12:59:30 +0000
Message-ID: <307751.patch.c307d28e8ccb@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/c307d28e8ccb21b04fd1e3061998eefd7aaab02a
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libevt-python/default.nix  | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libevt-python/default.nix

diff --git a/pkgs/development/python-modules/libevt-python/default.nix b/pkgs/development/python-modules/libevt-python/default.nix
new file mode 100644
index 000000000000..999e80c197fe
--- /dev/null
+++ b/pkgs/development/python-modules/libevt-python/default.nix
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
+  pname = "libevt-python";
+  version = "20240421";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-z2kZ+rl7IEZpANJ4Vc9JiSMz5PLuQ5ySDoX6JgtZ1xU=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyevt" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libevt/releases/releases/tag/${version}";
+    description = "Python bindings module for libevt";
+    homepage = "https://github.com/libyal/libevt";
+    downloadPage = "https://github.com/libyal/libevt/releases";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 35436b5a124a..a788bdc4b686 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6618,6 +6618,8 @@ self: super: with self; {
 
   libevdev = callPackage ../development/python-modules/libevdev { };
 
+  libevt-python = callPackage ../development/python-modules/libevt-python { };
+
   libfdt = toPythonModule (pkgs.dtc.override {
     inherit python;
     pythonSupport = true;
