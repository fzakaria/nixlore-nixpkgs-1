From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/45] python3Packages.libregf-python: init at 20240421
Date: Mon, 29 Apr 2024 12:59:50 +0000
Message-ID: <307751.patch.ec9ee7999cc1@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/ec9ee7999cc1e811261859ed02110729063d5f2a
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libregf-python/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libregf-python/default.nix

diff --git a/pkgs/development/python-modules/libregf-python/default.nix b/pkgs/development/python-modules/libregf-python/default.nix
new file mode 100644
index 000000000000..8e5d1bed5f3f
--- /dev/null
+++ b/pkgs/development/python-modules/libregf-python/default.nix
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
+  pname = "libregf-python";
+  version = "20240421";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-oYbCR1zX59Cj4yQbM1fk5SC/YFB14BmiL0F4mix0Gvw=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyregf" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libregf/releases/tag/${version}";
+    description = "Python bindings module for libregf";
+    downloadPage = "https://github.com/libyal/libregf/releases";
+    homepage = "https://github.com/libyal/libregf";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f4c24071719..d9c7f7251f2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6734,6 +6734,8 @@ self: super: with self; {
     inherit (self) python libxml2;
   });
 
+  libregf-python = callPackage ../development/python-modules/libregf-python { };
+
   librepo = lib.pipe pkgs.librepo [
     toPythonModule
     (p: p.overrideAttrs (super: { meta = super.meta // { outputsToInstall = [ "py" ]; }; }))
