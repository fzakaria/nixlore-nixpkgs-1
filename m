From: "Mike cm" <mikecmcleod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Python package pyperf:2.6.1 -> 2.6.2
Date: Mon, 13 Nov 2023 15:30:44 +0000
Message-ID: <267236.patch.c299a4fa6fd0@nixpkgs.nixlore.dev>
In-Reply-To: <267236@nixpkgs.nixlore.dev>
References: <267236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267236/commits/c299a4fa6fd0bd5127dad5c619240cfd14449531
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                |  6 ++++++
 .../python-modules/pyperf/default.nix          | 18 +++++++-----------
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a45a827946c5..e8054c896bc5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11719,6 +11719,12 @@
     github = "mikefaille";
     githubId = 978196;
     name = "Michaël Faille";
+  };
+    mikecm = {
+    email = "mikecmcleod@gmail.com";
+    github = "MaxwellDupre";
+    githubId = 14096356;
+    name = "Michael McLeod";
   };
   mikesperber = {
     email = "sperber@deinprogramm.de";
diff --git a/pkgs/development/python-modules/pyperf/default.nix b/pkgs/development/python-modules/pyperf/default.nix
index fc87620c6b9c..3342ab818c4e 100644
--- a/pkgs/development/python-modules/pyperf/default.nix
+++ b/pkgs/development/python-modules/pyperf/default.nix
@@ -1,30 +1,26 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, fetchpatch
 , pythonOlder
 , psutil
 , unittestCheckHook
+, setuptools-scm
 }:
 
 buildPythonPackage rec {
   pname = "pyperf";
-  version = "2.6.1";
-  format = "setuptools";
+  version = "2.6.2";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Fxrqabjv3mEhDlEhZth2Tndlqcdni3aAUhdLAfNJ8kc=";
+     sha256 = "sha256-ZNj63OanT0ePKYMsHqoqBIVmVev/FyktUjf8gxfDo8U=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-pythonpath-in-tests.patch";
-      url = "https://github.com/psf/pyperf/commit/d373c5e56c0257d2d7abd705b676bea25cf66566.patch";
-      hash = "sha256-2q1fTf+uU3qj3BG8P5otX4f7mSTnQxm4sfmmgIUuszA=";
-    })
+  nativeBuildInputs = [
+    setuptools-scm
   ];
 
   propagatedBuildInputs = [
@@ -43,4 +39,4 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = [ ];
   };
-}
+}
\ No newline at end of file
