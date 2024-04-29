From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/45] python3Packages.libvmdk-python: init at 20240303
Date: Mon, 29 Apr 2024 12:59:56 +0000
Message-ID: <307751.patch.7633a3db27d7@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/7633a3db27d733239452c67520c20115c768cb01
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libvmdk-python/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/libvmdk-python/default.nix

diff --git a/pkgs/development/python-modules/libvmdk-python/default.nix b/pkgs/development/python-modules/libvmdk-python/default.nix
new file mode 100644
index 000000000000..fe6ea9ee4d8b
--- /dev/null
+++ b/pkgs/development/python-modules/libvmdk-python/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+  zlib,
+  ...
+}:
+buildPythonPackage rec {
+  pname = "libvmdk-python";
+  version = "20240303";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-v4/9iiMfOtF12DQIThLkL29NmVP1lNK0fwbLsZIX0v4=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ zlib ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyvmdk" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libvmdk/releases/tag/${version}";
+    description = "Python bindings module for libvmdk";
+    downloadPage = "https://github.com/libyal/libvmdk/releases";
+    homepage = "https://github.com/libyal/libvmdk";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f46b41d6a84..3e27f2bf0d82 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6812,6 +6812,8 @@ self: super: with self; {
     inherit (pkgs) libvirt;
   };
 
+  libvmdk-python = callPackage ../development/python-modules/libvmdk-python { };
+
   libxml2 = (toPythonModule (pkgs.libxml2.override {
     pythonSupport = true;
     inherit python;
