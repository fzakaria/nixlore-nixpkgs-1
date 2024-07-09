From: "Dominic Shelton" <frogamic@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyocd: python 3.12 fixes
Date: Tue, 09 Jul 2024 07:27:37 +0000
Message-ID: <325770.patch.b4c2f1696780@nixpkgs.nixlore.dev>
In-Reply-To: <325770@nixpkgs.nixlore.dev>
References: <325770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325770/commits/b4c2f16967805dc663d505a2ada9d212f6707d24
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyocd/default.nix           | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyocd/default.nix b/pkgs/development/python-modules/pyocd/default.nix
index 7f7f8d2465a3..f1c349f6b13f 100644
--- a/pkgs/development/python-modules/pyocd/default.nix
+++ b/pkgs/development/python-modules/pyocd/default.nix
@@ -17,7 +17,6 @@
   pylink-square,
   pyusb,
   pyyaml,
-  setuptools,
   setuptools-scm,
   typing-extensions,
   stdenv,
@@ -44,17 +43,11 @@ buildPythonPackage rec {
     })
   ];
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "libusb-package>=1.0,<2.0" ""
-  '';
+  pythonRemoveDeps = [ "libusb-package" ];
 
-  nativeBuildInputs = [
-    setuptools
-    setuptools-scm
-  ];
+  build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     capstone_4
     cmsis-pack-manager
     colorama
@@ -74,6 +67,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyocd" ];
 
+  disabledTests = [
+    # AttributeError: 'not_called' is not a valid assertion
+    "test_transfer_err_not_flushed"
+  ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
