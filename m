From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/45] python3Packages.libvsgpt-python: init at 20240228
Date: Mon, 29 Apr 2024 12:59:58 +0000
Message-ID: <307751.patch.764ce9df6f7b@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/764ce9df6f7b37ca025924b4ba64d462bb38abd2
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libvsgpt-python/default.nix               | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libvsgpt-python/default.nix

diff --git a/pkgs/development/python-modules/libvsgpt-python/default.nix b/pkgs/development/python-modules/libvsgpt-python/default.nix
new file mode 100644
index 000000000000..57d9d694285b
--- /dev/null
+++ b/pkgs/development/python-modules/libvsgpt-python/default.nix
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
+  pname = "libvsgpt-python";
+  version = "20240228";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-6knIN5K0m0s5Wp7++tEuCBhhhu+Ego2OvRv87RAA3lQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyvsgpt" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libvsgpt/releases/tag/${version}";
+    description = "Python bindings module for libvsgpt";
+    downloadPage = "https://github.com/libyal/libvsgpt/releases";
+    homepage = "https://github.com/libyal/libvsgpt";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b0ab4c0b57a..a7e27a64b29d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6816,6 +6816,8 @@ self: super: with self; {
 
   libvsapm-python = callPackage ../development/python-modules/libvsapm-python { };
 
+  libvsgpt-python = callPackage ../development/python-modules/libvsgpt-python { };
+
   libxml2 = (toPythonModule (pkgs.libxml2.override {
     pythonSupport = true;
     inherit python;
