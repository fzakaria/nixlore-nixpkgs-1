From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/45] python3Packages.libewf-python: init at 20231119
Date: Mon, 29 Apr 2024 12:59:32 +0000
Message-ID: <307751.patch.8be414d90203@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/8be414d9020344ba6f8cf80ce3887fa979a2d737
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libewf-python/default.nix  | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/libewf-python/default.nix

diff --git a/pkgs/development/python-modules/libewf-python/default.nix b/pkgs/development/python-modules/libewf-python/default.nix
new file mode 100644
index 000000000000..70c641c81fe1
--- /dev/null
+++ b/pkgs/development/python-modules/libewf-python/default.nix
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
+  pname = "libewf-python";
+  version = "20231119";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-35hPmLSVZnAQTputkeputePD2pVwYOt7qerbAe8CE4I=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ zlib ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyewf" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libewf/releases/tag/${version}";
+    description = "Python bindings module for libewf";
+    downloadPage = "https://github.com/libyal/libewf/releases";
+    homepage = "https://github.com/libyal/libewf";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 52ecdf166364..4af2cdfb2898 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6622,6 +6622,8 @@ self: super: with self; {
 
   libevtx-python = callPackage ../development/python-modules/libevtx-python { };
 
+  libewf-python = callPackage ../development/python-modules/libewf-python { };
+
   libfdt = toPythonModule (pkgs.dtc.override {
     inherit python;
     pythonSupport = true;
