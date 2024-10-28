From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.django-storages: Fix tests
Date: Mon, 28 Oct 2024 08:33:08 +0000
Message-ID: <351838.patch.7664e3024cb2@nixpkgs.nixlore.dev>
In-Reply-To: <351838@nixpkgs.nixlore.dev>
References: <351838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351838/commits/7664e3024cb29feaad3c7e35fd5130eb8085b111
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-storages/default.nix  | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-storages/default.nix b/pkgs/development/python-modules/django-storages/default.nix
index 1014efc09e65..705788845845 100644
--- a/pkgs/development/python-modules/django-storages/default.nix
+++ b/pkgs/development/python-modules/django-storages/default.nix
@@ -15,6 +15,7 @@
   pythonOlder,
   rsa,
   setuptools,
+  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -31,6 +32,16 @@ buildPythonPackage rec {
     hash = "sha256-nlM/XPot3auLzNsnHCVtog2WmiaibDRgbPOw9A5F9QI=";
   };
 
+  patches = [
+    # Add Moto 5 support
+    # https://github.com/jschneier/django-storages/pull/1464
+    (fetchpatch {
+      url = "https://github.com/jschneier/django-storages/commit/e1aedcf2d137f164101d31f2f430f1594eedd78c.patch";
+      hash = "sha256-jSb/uJ0RXvPsXl+WUAzAgDvJl9Y3ad2F30X1SbsCc04=";
+      name = "add_moto_5_support.patch";
+    })
+  ];
+
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [ django ];
@@ -58,14 +69,10 @@ buildPythonPackage rec {
 
   disabledTests = [
     # AttributeError: 'str' object has no attribute 'universe_domain'
+    # https://github.com/jschneier/django-storages/issues/1463
     "test_storage_save_gzip"
   ];
 
-  disabledTestPaths = [
-    # ImportError: cannot import name 'mock_s3' from 'moto'
-    "tests/test_s3.py"
-  ];
-
   meta = with lib; {
     description = "Collection of custom storage backends for Django";
     changelog = "https://github.com/jschneier/django-storages/blob/${version}/CHANGELOG.rst";
