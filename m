From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.passlib: modernize and adopt
Date: Mon, 28 Oct 2024 15:09:55 +0000
Message-ID: <351911.patch.fe04acd93b8c@nixpkgs.nixlore.dev>
In-Reply-To: <351911@nixpkgs.nixlore.dev>
References: <351911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351911/commits/fe04acd93b8cdb6aed211bdce9b164b39b6fe03d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/passlib/default.nix        | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/passlib/default.nix b/pkgs/development/python-modules/passlib/default.nix
index 7bbd361cb2b1..98be7873032a 100644
--- a/pkgs/development/python-modules/passlib/default.nix
+++ b/pkgs/development/python-modules/passlib/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitLab,
   argon2-cffi,
   bcrypt,
   cryptography,
@@ -14,15 +14,20 @@
 buildPythonPackage rec {
   pname = "passlib";
   version = "1.7.4";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-3v1Q9ytlxUAqssVzgwppeOXyAq0NmEeTyN3ixBUuvgQ";
+  src = fetchFromGitLab {
+    domain = "foss.heptapod.net";
+    owner = "python-libs";
+    repo = "passlib";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Mx2Xg/KAEfvfep2B/gWATTiAPJc+f22MTcsEdRpt3n8=";
   };
 
+  build-system = [ setuptools ];
+
   dependencies = [ setuptools ];
 
   optional-dependencies = {
@@ -60,10 +65,11 @@ buildPythonPackage rec {
     "--deselect=passlib/tests/test_handlers.py::sha256_crypt_os_crypt_test::test_82_crypt_support"
   ];
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://foss.heptapod.net/python-libs/passlib/-/blob/${version}/docs/history/${lib.versions.majorMinor version}.rst";
     description = "Password hashing library for Python";
     homepage = "https://foss.heptapod.net/python-libs/passlib";
-    license = licenses.bsdOriginal;
-    maintainers = [ ];
+    license = lib.licenses.bsdOriginal;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
