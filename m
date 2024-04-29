From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/45] python3Packages.libscca-python: init at 20240215
Date: Mon, 29 Apr 2024 12:59:51 +0000
Message-ID: <307751.patch.46f33553e01c@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/46f33553e01c03ff186952b16669ecdb9d5aed16
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libscca-python/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/libscca-python/default.nix

diff --git a/pkgs/development/python-modules/libscca-python/default.nix b/pkgs/development/python-modules/libscca-python/default.nix
new file mode 100644
index 000000000000..1d06f826ef57
--- /dev/null
+++ b/pkgs/development/python-modules/libscca-python/default.nix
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
+  pname = "libscca-python";
+  version = "20240215";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-hes6R8xO0ZlEtalRz0NHaFuW7v0J5P6AKAFSNqoYjWw=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyscca" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libscca/releases/tag/${version}";
+    description = "Python bindings module for libscca";
+    downloadPage = "https://github.com/libyal/libscca/releases";
+    homepage = "https://github.com/libyal/libscca";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d9c7f7251f2a..18aacc038d20 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6757,6 +6757,7 @@ self: super: with self; {
 
   libsavitar = callPackage ../development/python-modules/libsavitar { };
 
+  libscca-python = callPackage ../development/python-modules/libscca-python { };
 
   libsixel = callPackage ../development/python-modules/libsixel {
     inherit (pkgs) libsixel;
