From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.lmdb: switch to pypa builder
Date: Fri, 17 Jan 2025 15:06:54 +0000
Message-ID: <374571.patch.8c874fbdb4c6@nixpkgs.nixlore.dev>
In-Reply-To: <374571@nixpkgs.nixlore.dev>
References: <374571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374571/commits/8c874fbdb4c6e51fad17aa1be18366b8eaab2b86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lmdb/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/lmdb/default.nix b/pkgs/development/python-modules/lmdb/default.nix
index d1d88ac46917..d298f53e4015 100644
--- a/pkgs/development/python-modules/lmdb/default.nix
+++ b/pkgs/development/python-modules/lmdb/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   pytestCheckHook,
   cffi,
   lmdb,
@@ -11,7 +12,7 @@
 buildPythonPackage rec {
   pname = "lmdb";
   version = "1.6.2";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -20,8 +21,12 @@ buildPythonPackage rec {
     hash = "sha256-0o4/pZk1/2iIWHYOxS8gLsuMEImj9o0fFi6jB40VHnM=";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [ lmdb ];
 
+  pythonImportsCheck = [ "lmdb" ];
+
   nativeCheckInputs = [
     cffi
     pytestCheckHook
@@ -29,12 +34,12 @@ buildPythonPackage rec {
 
   LMDB_FORCE_SYSTEM = 1;
 
-  meta = with lib; {
+  meta = {
     description = "Universal Python binding for the LMDB 'Lightning' Database";
     homepage = "https://github.com/dw/py-lmdb";
     changelog = "https://github.com/jnwatson/py-lmdb/blob/py-lmdb_${version}/ChangeLog";
-    license = licenses.openldap;
-    maintainers = with maintainers; [
+    license = lib.licenses.openldap;
+    maintainers = with lib.maintainers; [
       copumpkin
       ivan
     ];
