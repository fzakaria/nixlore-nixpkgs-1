From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/45] python3Packages.libsmdev-python: init at 20240309
Date: Mon, 29 Apr 2024 12:59:53 +0000
Message-ID: <307751.patch.d71e47568ca3@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/d71e47568ca3a3535c097f5a58e6c9305afd7daf
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libsmdev-python/default.nix               | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libsmdev-python/default.nix

diff --git a/pkgs/development/python-modules/libsmdev-python/default.nix b/pkgs/development/python-modules/libsmdev-python/default.nix
new file mode 100644
index 000000000000..7b15c78b9952
--- /dev/null
+++ b/pkgs/development/python-modules/libsmdev-python/default.nix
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
+  pname = "libsmdev-python";
+  version = "20240309";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ERRXEggcxoRob3nnC9hQ9JMOfuvc9CXIOKFlrblcg9g=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pysmdev" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libsmdev/releases/tag/${version}";
+    description = "Python bindings module for libsmdev";
+    downloadPage = "https://github.com/libyal/libsmdev/releases";
+    homepage = "https://github.com/libyal/libsmdev";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 72f1263bba97..ee206fcbdd75 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6782,6 +6782,8 @@ self: super: with self; {
     (p: p.py)
   ];
 
+  libsmdev-python = callPackage ../development/python-modules/libsmdev-python { };
+
   libsoundtouch = callPackage ../development/python-modules/libsoundtouch { };
 
   libthumbor = callPackage ../development/python-modules/libthumbor { };
