From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/45] python3Packages.libcreg-python: init at 20240419
Date: Mon, 29 Apr 2024 12:59:28 +0000
Message-ID: <307751.patch.5db5652c8350@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/5db5652c83503704531ac96686488f7b6ff2c223
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libcreg-python/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libcreg-python/default.nix

diff --git a/pkgs/development/python-modules/libcreg-python/default.nix b/pkgs/development/python-modules/libcreg-python/default.nix
new file mode 100644
index 000000000000..0db01feeeda7
--- /dev/null
+++ b/pkgs/development/python-modules/libcreg-python/default.nix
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
+  pname = "libcreg-python";
+  version = "20240419";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-yXis81GljgJSP6N/Vl7xWkNq049w/lqVjYBEZWL4/04=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pycreg" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libcreg/releases/tag/${version}";
+    description = "Python bindings module for libcreg";
+    homepage = "https://github.com/libyal/libcreg";
+    downloadPage = "https://github.com/libyal/libcreg/releases";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e06f24b3696d..498d910c2bb4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6603,6 +6603,8 @@ self: super: with self; {
     (p: p.py)
   ];
 
+  libcreg-python = callPackage ../development/python-modules/libcreg-python { };
+
   libcst = callPackage ../development/python-modules/libcst { };
 
   libdnf = lib.pipe pkgs.libdnf [
