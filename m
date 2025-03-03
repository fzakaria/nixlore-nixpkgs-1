From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python312Packages.pandoc-xnos: patch for Pandoc 3 support
Date: Mon, 03 Mar 2025 09:19:02 +0000
Message-ID: <386652.patch.07f90d76fd5e@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/07f90d76fd5e79f61392a3c8499ad3399dba0133
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f66a02cca8f5c280546f7f1767fa9a1aae4ebfe4)
---
 .../python-modules/pandoc-xnos/default.nix    | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pandoc-xnos/default.nix b/pkgs/development/python-modules/pandoc-xnos/default.nix
index af8c05f9a9eb..669dc5a873ea 100644
--- a/pkgs/development/python-modules/pandoc-xnos/default.nix
+++ b/pkgs/development/python-modules/pandoc-xnos/default.nix
@@ -1,7 +1,8 @@
 {
+  lib,
   buildPythonPackage,
   fetchFromGitHub,
-  lib,
+  fetchpatch,
   pandocfilters,
   psutil,
   setuptools,
@@ -10,20 +11,29 @@
 buildPythonPackage rec {
   pname = "pandoc-xnos";
   version = "2.5.0";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tomduck";
-    repo = pname;
-    rev = version;
+    repo = "pandox-xnos";
+    tag = version;
     hash = "sha256-beiGvN0DS6s8wFjcDKozDuwAM2OApX3lTRaUDRUqLeU=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  patches = [
+    # This patch fix the Pandoc 3 compatibility.
+    # See: https://github.com/tomduck/pandoc-xnos/pull/29
+    (fetchpatch {
+      url = "https://github.com/tomduck/pandoc-xnos/commit/284474574f51888be75603e7d1df667a0890504d.patch";
+      hash = "sha256-j6xaFXo3jtXGPL58aIp8RTqeQZhJ8cVKL/iUbUhXBF0=";
+    })
+  ];
+
+  build-system = [ setuptools ];
 
   pythonRelaxDeps = [ "psutil" ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     pandocfilters
     psutil
   ];
@@ -33,11 +43,11 @@ buildPythonPackage rec {
   # tests need some patching
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Pandoc filter suite providing facilities for cross-referencing in markdown documents";
     mainProgram = "pandoc-xnos";
     homepage = "https://github.com/tomduck/pandoc-xnos";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ ppenguin ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ppenguin ];
   };
 }
