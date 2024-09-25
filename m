From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] html5lib: switch to maintained fork
Date: Wed, 25 Sep 2024 07:10:15 +0000
Message-ID: <344370.patch.414352faa36d@nixpkgs.nixlore.dev>
In-Reply-To: <344370@nixpkgs.nixlore.dev>
References: <344370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344370/commits/414352faa36dbfc134ca6021b12e234ba8ff0fe0
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also allows us to re-enable tests.
---
 .../python-modules/html5lib/default.nix       | 36 ++++++-------------
 1 file changed, 11 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/html5lib/default.nix b/pkgs/development/python-modules/html5lib/default.nix
index 0d294f93b7a6..559f53b0de17 100644
--- a/pkgs/development/python-modules/html5lib/default.nix
+++ b/pkgs/development/python-modules/html5lib/default.nix
@@ -2,49 +2,35 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
-  six,
-  webencodings,
-  mock,
   pytest-expect,
   pytestCheckHook,
+  lxml,
 }:
 
 buildPythonPackage rec {
   pname = "html5lib";
-  version = "1.1";
+  version = "1.2";
   format = "setuptools";
 
+  # html5lib has not received any updates since 2020
+  # This fork mainly focus on fixing compatibility issues
+  # and remove ancient python versions support
+  # See https://github.com/html5lib/html5lib-python/issues/577
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "b2e5b40261e20f354d198eae92afc10d750afb487ed5e50f9c4eaf07c184146f";
+    pname = "html5lib_modern";
+    inherit version;
+    sha256 = "sha256-H62/wn6pVUMScOTnmkpMKQuhHDowmKlcwi3HPjEqF2g=";
   };
 
-  patches = [
-    # Fix compatibility with pytest 6.
-    # Will be included in the next release after 1.1.
-    (fetchpatch {
-      url = "https://github.com/html5lib/html5lib-python/commit/2c19b9899ab3a3e8bd0ca35e5d78544334204169.patch";
-      hash = "sha256-VGCeB6o2QO/skeCZs8XLPfgEYVOSRL8cCpG7ajbZWEs=";
-    })
-  ];
-
-  propagatedBuildInputs = [
-    six
-    webencodings
-  ];
+  checkInputs = [ lxml ];
 
-  # latest release not compatible with pytest 6
-  doCheck = false;
   nativeCheckInputs = [
-    mock
     pytest-expect
     pytestCheckHook
   ];
 
   meta = {
-    homepage = "https://github.com/html5lib/html5lib-python";
-    downloadPage = "https://github.com/html5lib/html5lib-python/releases";
+    homepage = "https://pypi.org/project/html5lib-modern/";
     description = "HTML parser based on WHAT-WG HTML5 specification";
     longDescription = ''
       html5lib is a pure-python library for parsing HTML. It is designed to
