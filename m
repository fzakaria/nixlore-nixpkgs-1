From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/45] python3Packages.libmsiecf-python: init at 20240425
Date: Mon, 29 Apr 2024 12:59:46 +0000
Message-ID: <307751.patch.360a2924b148@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/360a2924b14888c3afda439d18171a565982a28d
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libmsiecf-python/default.nix              | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libmsiecf-python/default.nix

diff --git a/pkgs/development/python-modules/libmsiecf-python/default.nix b/pkgs/development/python-modules/libmsiecf-python/default.nix
new file mode 100644
index 000000000000..a7c8d903b3f1
--- /dev/null
+++ b/pkgs/development/python-modules/libmsiecf-python/default.nix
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
+  pname = "libmsiecf-python";
+  version = "20240425";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-mdylekKq2hfUO8xQkbvr9F0X5hMp2zE3qkFvfyw9rhY=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pymsiecf" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libmsiecf/releases/tag/${version}";
+    description = "Python bindings module for libmsiecf";
+    downloadPage = "https://github.com/libyal/libmsiecf/releases";
+    homepage = "https://github.com/libyal/libmsiecf";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89bffdfcedc4..91ee9d2a648f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6700,6 +6700,8 @@ self: super: with self; {
 
   libmr = callPackage ../development/python-modules/libmr { };
 
+  libmsiecf-python = callPackage ../development/python-modules/libmsiecf-python { };
+
   libnacl = callPackage ../development/python-modules/libnacl {
     inherit (pkgs) libsodium;
   };
