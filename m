From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.pybids: fix build
Date: Wed, 06 Nov 2024 01:35:56 +0000
Message-ID: <353943.patch.221b2afe7346@nixpkgs.nixlore.dev>
In-Reply-To: <353943@nixpkgs.nixlore.dev>
References: <353943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353943/commits/221b2afe734658cc09f2b9fdec0cc1783990b0f0
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybids/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pybids/default.nix b/pkgs/development/python-modules/pybids/default.nix
index 80db75b9551a..aaf3efd234cd 100644
--- a/pkgs/development/python-modules/pybids/default.nix
+++ b/pkgs/development/python-modules/pybids/default.nix
@@ -12,6 +12,7 @@
   nibabel,
   bids-validator,
   sqlalchemy,
+  universal-pathlib,
   pytestCheckHook,
   versioneer,
 }:
@@ -31,12 +32,12 @@ buildPythonPackage rec {
     "sqlalchemy"
   ];
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     versioneer
   ] ++ versioneer.optional-dependencies.toml;
 
-  propagatedBuildInputs = [
+  dependencies = [
     bids-validator
     click
     formulaic
@@ -46,6 +47,7 @@ buildPythonPackage rec {
     pandas
     scipy
     sqlalchemy
+    universal-pathlib
   ];
 
   pythonImportsCheck = [ "bids" ];
@@ -64,12 +66,12 @@ buildPythonPackage rec {
     "test_to_df"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Python tools for querying and manipulating BIDS datasets";
     homepage = "https://github.com/bids-standard/pybids";
     changelog = "https://github.com/bids-standard/pybids/blob/${version}/CHANGELOG.rst";
-    license = licenses.mit;
-    maintainers = [ ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ wegank ];
     mainProgram = "pybids";
   };
 }
