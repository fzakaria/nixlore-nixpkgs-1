From: "Benjamin Saunders" <ben.e.saunders@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.pycodec2: init at 3.1.0
Date: Wed, 02 Jul 2025 01:13:56 +0000
Message-ID: <421656.patch.a0eee1a578ef@nixpkgs.nixlore.dev>
In-Reply-To: <421656@nixpkgs.nixlore.dev>
References: <421656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421656/commits/a0eee1a578ef55934121798e9391c4f33e4014e4
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycodec2/default.nix       | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycodec2/default.nix

diff --git a/pkgs/development/python-modules/pycodec2/default.nix b/pkgs/development/python-modules/pycodec2/default.nix
new file mode 100644
index 000000000000..c608b32722f2
--- /dev/null
+++ b/pkgs/development/python-modules/pycodec2/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  codec2,
+  cython,
+  numpy_1,
+}:
+
+buildPythonPackage rec {
+  pname = "pycodec2";
+  version = "3.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-eDvz1EkdEaYily25MX2xyUCPrUjT1dtHrRROVaVkkHA=";
+  };
+
+  build-system = [
+    setuptools
+    cython
+    numpy_1
+  ];
+
+  dependencies = [
+    codec2
+    numpy_1
+  ];
+
+  meta = {
+    description = "Cython wrapper for Codec 2";
+    homepage = "https://github.com/gregorias/pycodec2";
+    license = lib.licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 664feea111d7..2efca39cea84 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12368,6 +12368,8 @@ self: super: with self; {
 
   pycocotools = callPackage ../development/python-modules/pycocotools { };
 
+  pycodec2 = callPackage ../development/python-modules/pycodec2 { };
+
   pycodestyle = callPackage ../development/python-modules/pycodestyle { };
 
   pycognito = callPackage ../development/python-modules/pycognito { };
