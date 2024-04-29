From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/45] python3Packages.libvslvm-python: init at 20240301
Date: Mon, 29 Apr 2024 13:00:00 +0000
Message-ID: <307751.patch.89c558b6e3b4@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/89c558b6e3b4c042d69e92c48ebe436518cec6f9
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libvslvm-python/default.nix               | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libvslvm-python/default.nix

diff --git a/pkgs/development/python-modules/libvslvm-python/default.nix b/pkgs/development/python-modules/libvslvm-python/default.nix
new file mode 100644
index 000000000000..9bbf0b63d5a3
--- /dev/null
+++ b/pkgs/development/python-modules/libvslvm-python/default.nix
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
+  pname = "libvslvm-python";
+  version = "20240301";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-1+7okPMphNzQl5kCf7wQaNgu4xonFyjLvV6AT7WTfUw=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyvslvm" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libvslvm/releases/tag/${version}";
+    description = "Python bindings module for libvslvm";
+    downloadPage = "https://github.com/libyal/libvslvm/releases";
+    homepage = "https://github.com/libyal/libvslvm";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d3c7cb43753e..60f5cccf1445 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6820,6 +6820,8 @@ self: super: with self; {
 
   libvshadow-python = callPackage ../development/python-modules/libvshadow-python { };
 
+  libvslvm-python = callPackage ../development/python-modules/libvslvm-python { };
+
   libxml2 = (toPythonModule (pkgs.libxml2.override {
     pythonSupport = true;
     inherit python;
