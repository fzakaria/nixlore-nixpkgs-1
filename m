From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.python3-application: Modernise
Date: Tue, 01 Jul 2025 13:50:53 +0000
Message-ID: <421509.patch.dfcb217fd0e0@nixpkgs.nixlore.dev>
In-Reply-To: <421509@nixpkgs.nixlore.dev>
References: <421509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421509/commits/dfcb217fd0e050868f56686d71ba5a6fbf615f8e
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- format -> pyproject
- propagatedBuildInputs -> dependencies
- Drop meta-wide "with lib"
---
 .../python-modules/python3-application/default.nix   | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python3-application/default.nix b/pkgs/development/python-modules/python3-application/default.nix
index 86535ce3fe74..3101e29049d1 100644
--- a/pkgs/development/python-modules/python3-application/default.nix
+++ b/pkgs/development/python-modules/python3-application/default.nix
@@ -11,7 +11,7 @@
 buildPythonPackage rec {
   pname = "python3-application";
   version = "3.0.9";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = !isPy3k;
 
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     hash = "sha256-79Uu9zaBIuuc+1O5Y7Vp4Qg2/aOrwvmdi5G/4AvL+T4=";
   };
 
-  propagatedBuildInputs = [
+  dependencies = [
     zope-interface
     twisted
   ];
@@ -33,15 +33,15 @@ buildPythonPackage rec {
     rev-prefix = "release-";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Collection of modules that are useful when building python applications";
     homepage = "https://github.com/AGProjects/python3-application";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [
       chanley
       yureien
     ];
-    teams = [ teams.ngi ];
+    teams = [ lib.teams.ngi ];
     longDescription = ''
       This package is a collection of modules that are useful when building python applications. Their purpose is to eliminate the need to divert resources into implementing the small tasks that every application needs to do in order to run successfully and focus instead on the application logic itself.
       The modules that the application package provides are:
