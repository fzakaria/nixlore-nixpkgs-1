From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/45] python3Packages.libluksde-python: init at 20240114
Date: Mon, 29 Apr 2024 12:59:44 +0000
Message-ID: <307751.patch.028be8f54efc@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/028be8f54efc885c4ba28540c5e2c00af6b44b62
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libluksde-python/default.nix              | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libluksde-python/default.nix

diff --git a/pkgs/development/python-modules/libluksde-python/default.nix b/pkgs/development/python-modules/libluksde-python/default.nix
new file mode 100644
index 000000000000..f4f3096e5b37
--- /dev/null
+++ b/pkgs/development/python-modules/libluksde-python/default.nix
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
+  pname = "libluksde-python";
+  version = "20240114";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-3memvir7wBXruXgmVG83aw6NI/T/jIw2mWnJFuoPuBc=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyluksde" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libluksde/releases/tag/${version}";
+    description = "Python bindings module for libluksde";
+    downloadPage = "https://github.com/libyal/libluksde/releases";
+    homepage = "https://github.com/libyal/libluksde";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f9e8b78a070..10106426c475 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6675,6 +6675,8 @@ self: super: with self; {
 
   liblnk-python = callPackage ../development/python-modules/liblnk-python { };
 
+  libluksde-python = callPackage ../development/python-modules/libluksde-python { };
+
   liblzfse = callPackage ../development/python-modules/liblzfse {
     inherit (pkgs) lzfse;
   };
