From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/45] python3Packages.libevtx-python: init at 20240204
Date: Mon, 29 Apr 2024 12:59:31 +0000
Message-ID: <307751.patch.903baed159dd@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/903baed159dd6f265c29565b204749ec6b88600d
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libevtx-python/default.nix | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libevtx-python/default.nix

diff --git a/pkgs/development/python-modules/libevtx-python/default.nix b/pkgs/development/python-modules/libevtx-python/default.nix
new file mode 100644
index 000000000000..e2f7444f1e48
--- /dev/null
+++ b/pkgs/development/python-modules/libevtx-python/default.nix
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
+  pname = "libevtx-python";
+  version = "20240204";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-ndEyCnp8H8D9y8bw5i3noEeSMo+R9FmavaM/FeQbCyI=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyevtx" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libevtx/releases/tag/${version}";
+    description = "Python bindings module for libevtx";
+    homepage = "https://github.com/libyal/libevtx";
+    downloadPage = "https://github.com/libyal/libevtx/releases";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a788bdc4b686..52ecdf166364 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6620,6 +6620,8 @@ self: super: with self; {
 
   libevt-python = callPackage ../development/python-modules/libevt-python { };
 
+  libevtx-python = callPackage ../development/python-modules/libevtx-python { };
+
   libfdt = toPythonModule (pkgs.dtc.override {
     inherit python;
     pythonSupport = true;
