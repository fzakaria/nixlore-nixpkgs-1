From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.chevron: modernize
Date: Fri, 21 Mar 2025 14:33:19 +0000
Message-ID: <391879.patch.9db9840a37ff@nixpkgs.nixlore.dev>
In-Reply-To: <391879@nixpkgs.nixlore.dev>
References: <391879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391879/commits/9db9840a37ff46381069089f7c19815e4fbb4f66
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chevron/default.nix          | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/chevron/default.nix b/pkgs/development/python-modules/chevron/default.nix
index 999101057b2a..312c3ca27052 100644
--- a/pkgs/development/python-modules/chevron/default.nix
+++ b/pkgs/development/python-modules/chevron/default.nix
@@ -1,32 +1,37 @@
 {
-  lib,
   buildPythonPackage,
   fetchFromGitHub,
+  lib,
   python,
+  setuptools,
 }:
 
 buildPythonPackage {
   pname = "chevron";
   version = "0.14.0-unstable-2021-03-21";
-  format = "setuptools";
+  pyproject = true;
 
   # No tests available in the PyPI tarball
   src = fetchFromGitHub {
     owner = "noahmorrison";
     repo = "chevron";
     rev = "5e1c12827b7fc3db30cb3b24cae9a7ee3092822b";
-    sha256 = "sha256-44cxkliJJ+IozmhS4ekbb+pCa7tcUuX9tRNYTK0mC+w=";
+    hash = "sha256-44cxkliJJ+IozmhS4ekbb+pCa7tcUuX9tRNYTK0mC+w=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
   checkPhase = ''
     ${python.interpreter} test_spec.py
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/noahmorrison/chevron";
     description = "Python implementation of the mustache templating language";
     mainProgram = "chevron";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dhkl ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dhkl ];
   };
 }
