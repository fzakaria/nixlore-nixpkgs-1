From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/45] python3Packages.libsigscan-python: init at 20240219
Date: Mon, 29 Apr 2024 12:59:52 +0000
Message-ID: <307751.patch.62fd6d41b550@nixpkgs.nixlore.dev>
In-Reply-To: <307751@nixpkgs.nixlore.dev>
References: <307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307751/commits/62fd6d41b5505880b33212c7744cb4a5b160d49f
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libsigscan-python/default.nix             | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/libsigscan-python/default.nix

diff --git a/pkgs/development/python-modules/libsigscan-python/default.nix b/pkgs/development/python-modules/libsigscan-python/default.nix
new file mode 100644
index 000000000000..ec75bf24a185
--- /dev/null
+++ b/pkgs/development/python-modules/libsigscan-python/default.nix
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
+  pname = "libsigscan-python";
+  version = "20240219";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-iSsEQyHrBMcr+p+Vyei9J05+PXCWAvsR6G2EMVTXNGU=";
+  };
+
+  build-system = [ setuptools ];
+
+  disabled = pythonOlder "3.7";
+
+  pythonImportsCheck = [ "pysigscan" ];
+
+  meta = with lib; {
+    changelog = "https://github.com/libyal/libsigscan/releases/tag/${version}";
+    description = "Python bindings module for libsigscan";
+    downloadPage = "https://github.com/libyal/libsigscan/releases";
+    homepage = "https://github.com/libyal/libsigscan";
+    license = licenses.lgpl3Plus;
+    maintainers = [ maintainers.jayrovacsek ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 18aacc038d20..72f1263bba97 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6759,6 +6759,8 @@ self: super: with self; {
 
   libscca-python = callPackage ../development/python-modules/libscca-python { };
 
+  libsigscan-python = callPackage ../development/python-modules/libsigscan-python { };
+
   libsixel = callPackage ../development/python-modules/libsixel {
     inherit (pkgs) libsixel;
   };
