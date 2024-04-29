From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/45] python3Packages.libfshfs-python: init at 20240221
Date: Mon, 29 Apr 2024 12:59:37 +0000
Message-ID: <307751.patch.11d2f041f8ae@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/11d2f041f8ae7a77da209908551f010233e15d61
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libfshfs-python/default.nix               | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/libfshfs-python/default.nix

diff --git a/pkgs/development/python-modules/libfshfs-python/default.nix b/pkgs/development/python-modules/libfshfs-python/default.nix
new file mode 100644
index 000000000000..ef426e130ecb
--- /dev/null
+++ b/pkgs/development/python-modules/libfshfs-python/default.nix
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
+  pname = "libfshfs-python";
+  version = "20240221";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-7iSD02FCbgClPIbyK2jxbdpX91ccpUt+J0QTnPcSmbM=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ zlib ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pyfshfs" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libfshfs/releases/tag/${version}";
+    description = "Python bindings module for libfshfs";
+    downloadPage = "https://github.com/libyal/libfshfs/releases";
+    homepage = "https://github.com/libyal/libfshfs";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 99ed2b8152a7..aa345d00ca8e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6641,6 +6641,8 @@ self: super: with self; {
 
   libfsfat-python = callPackage ../development/python-modules/libfsfat-python { };
 
+  libfshfs-python = callPackage ../development/python-modules/libfshfs-python { };
+
   libgpiod = callPackage ../development/python-modules/libgpiod {
     inherit (pkgs) libgpiod;
   };
