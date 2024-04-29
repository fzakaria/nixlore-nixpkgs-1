From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/45] python3Packages.libfsext-python: init at 20240301
Date: Mon, 29 Apr 2024 12:59:35 +0000
Message-ID: <307751.patch.32a7da210cba@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/32a7da210cba7e294f1f5da05c9d71998d9bb775
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfsext-python/default.nix               | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfsext-python/default.nix

diff --git a/pkgs/development/python-modules/libfsext-python/default.nix b/pkgs/development/python-modules/libfsext-python/default.nix
new file mode 100644
index 000000000000..9b0da6f0a3ba
--- /dev/null
+++ b/pkgs/development/python-modules/libfsext-python/default.nix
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
+  pname = "libfsext-python";
+  version = "20240301";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-BZ8Jta4YoGMraoSbVheYi5BV8AdWjbPi142BdvRTW7g=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyfsext" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libfsext/releases/tag/${version}";
+    description = "Python bindings module for libfsext";
+    homepage = "https://github.com/libyal/libfsext";
+    downloadPage = "https://github.com/libyal/libfsext/releases";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86be3ce66804..b298e1f66d8a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6637,6 +6637,8 @@ self: super: with self; {
 
   libfsapfs-python = callPackage ../development/python-modules/libfsapfs-python { };
 
+  libfsext-python = callPackage ../development/python-modules/libfsext-python { };
+
   libgpiod = callPackage ../development/python-modules/libgpiod {
     inherit (pkgs) libgpiod;
   };
