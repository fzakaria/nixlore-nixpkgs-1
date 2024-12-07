From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.django-mfa3: Enable failing test
Date: Sat, 07 Dec 2024 23:47:58 +0000
Message-ID: <362977.patch.cb78e1cdb032@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977/commits/cb78e1cdb032bb6f9585f518217f782dcbda2405
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-mfa3/default.nix        | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-mfa3/default.nix b/pkgs/development/python-modules/django-mfa3/default.nix
index f93f543bf58d..3dc2ccc3d932 100644
--- a/pkgs/development/python-modules/django-mfa3/default.nix
+++ b/pkgs/development/python-modules/django-mfa3/default.nix
@@ -8,6 +8,7 @@
   fido2,
   qrcode,
   python,
+  fetchpatch,
 }:
 
 buildPythonPackage rec {
@@ -22,6 +23,16 @@ buildPythonPackage rec {
     hash = "sha256-O8po7VevqyHlP2isnNnLbpgfs1p4sFezxIZKMTgnwuY=";
   };
 
+  patches = [
+    # Fix for tests.tests.FIDO2Test.test_origin_https
+    # https://github.com/xi/django-mfa3/issues/24
+    (fetchpatch {
+      url = "https://github.com/xi/django-mfa3/commit/49003746783e32cd60e55c4593bef5d7e709c4bd.patch";
+      hash = "sha256-D3fPURAB+RC16fSd2COpCIcmjZW/1h92GOOhRczSVec=";
+      name = "test_origin_https_fix.patch";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -36,9 +47,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [ "qrcode" ];
 
   checkPhase = ''
-    # Disable failing test test_origin_https
-    # https://github.com/xi/django-mfa3/issues/24
-    ${python.interpreter} -m django test --settings tests.settings -k "not test_origin_https"
+    ${python.interpreter} -m django test --settings tests.settings
   '';
 
   meta = {
