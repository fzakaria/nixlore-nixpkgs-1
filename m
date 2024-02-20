From: =?utf-8?q?Robert_Sch=C3=BCtz?= <github@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python311Packages.ical: 6.1.1 -> 7.0.0"
Date: Tue, 20 Feb 2024 03:13:26 +0000
Message-ID: <290101.patch.256f2c6fceef@nixpkgs.nixlore.dev>
In-Reply-To: <290101@nixpkgs.nixlore.dev>
References: <290101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290101/commits/256f2c6fceef0cf24ca2d97afad4abbe202d35ec
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ical/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ical/default.nix b/pkgs/development/python-modules/ical/default.nix
index d7cf8e79fad5..d95a34fbbc84 100644
--- a/pkgs/development/python-modules/ical/default.nix
+++ b/pkgs/development/python-modules/ical/default.nix
@@ -11,30 +11,35 @@
 , pytest-golden
 , pytestCheckHook
 , pythonOlder
+, pythonRelaxDepsHook
 , python-dateutil
 , pyyaml
 , setuptools
-, syrupy
 }:
 
 buildPythonPackage rec {
   pname = "ical";
-  version = "7.0.0";
+  version = "6.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "allenporter";
-    repo = "ical";
+    repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-S/6zyUFXSWcnnLNSwz1smovSyodhKeRVbT9lj7+KLWo=";
+    hash = "sha256-pFmJYXIhc9jhpc9ZjSNaol5h5Jb8ZvxuQsQL/2Rjryc=";
   };
 
   nativeBuildInputs = [
+    pythonRelaxDepsHook
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "tzdata"
+  ];
+
   propagatedBuildInputs = [
     python-dateutil
     tzdata
@@ -50,7 +55,6 @@ buildPythonPackage rec {
     pytest-golden
     pytestCheckHook
     pyyaml
-    syrupy
   ];
 
   pythonImportsCheck = [
