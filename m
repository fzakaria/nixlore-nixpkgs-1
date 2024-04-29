From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/45] python3Packages.liblnk-python: init at 20240423
Date: Mon, 29 Apr 2024 12:59:43 +0000
Message-ID: <307751.patch.c209fcf2ff0f@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/c209fcf2ff0f0553fd115c837f9b57c05021a9a4
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/liblnk-python/default.nix  | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/liblnk-python/default.nix

diff --git a/pkgs/development/python-modules/liblnk-python/default.nix b/pkgs/development/python-modules/liblnk-python/default.nix
new file mode 100644
index 000000000000..18ad2db8cb50
--- /dev/null
+++ b/pkgs/development/python-modules/liblnk-python/default.nix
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
+  pname = "liblnk-python";
+  version = "20240423";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-oCRa/Z9Pbj5dnGbWR8c8PiChrfBPMpL4mGuMqw6Gfx8=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pylnk" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/liblnk/releases/tag/${version}";
+    description = "Python bindings module for liblnk";
+    downloadPage = "https://github.com/libyal/liblnk/releases";
+    homepage = "https://github.com/libyal/liblnk";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74037253e39d..2f9e8b78a070 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6673,6 +6673,8 @@ self: super: with self; {
 
   liblarch = callPackage ../development/python-modules/liblarch { };
 
+  liblnk-python = callPackage ../development/python-modules/liblnk-python { };
+
   liblzfse = callPackage ../development/python-modules/liblzfse {
     inherit (pkgs) lzfse;
   };
