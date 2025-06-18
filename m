From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smartypants: 2.0.1 -> 2.0.2
Date: Wed, 18 Jun 2025 04:41:48 +0000
Message-ID: <417737.patch.e5628b139ef4@nixpkgs.nixlore.dev>
In-Reply-To: <417737@nixpkgs.nixlore.dev>
References: <417737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417737/commits/e5628b139ef41584f82fafde4f081ac02b26455d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/leohemsted/smartypants.py/compare/refs/tags/v2.0.1...refs/tags/v2.0.2

Changelog: https://github.com/leohemsted/smartypants.py/blob/v2.0.2/CHANGES.rst
---
 .../python-modules/smartypants/default.nix    | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/smartypants/default.nix b/pkgs/development/python-modules/smartypants/default.nix
index bba548d81860..a9cef0233048 100644
--- a/pkgs/development/python-modules/smartypants/default.nix
+++ b/pkgs/development/python-modules/smartypants/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
   isPyPy,
   setuptools,
   docutils,
@@ -12,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "smartypants";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
   disabled = isPyPy;
@@ -21,18 +20,9 @@ buildPythonPackage rec {
     owner = "leohemsted";
     repo = "smartypants.py";
     tag = "v${version}";
-    hash = "sha256-V1rV1B8jVADkS0NhnDkoVz8xxkqrsIHb1mP9m5Z94QI=";
+    hash = "sha256-jSGiT36Rr0P6eEWZIHtMj4go3KGDRaF2spLxLNruDec=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      # https://github.com/leohemsted/smartypants.py/pull/21
-      name = "smartypants-3.12-compat.patch";
-      url = "https://github.com/leohemsted/smartypants.py/commit/ea46bf36343044a7a61ba3acce4a7f188d986ec5.patch";
-      hash = "sha256-9lsiiZKFFKHLy7j3y9ff4gt01szY+2AHpWPAKQgKwZg=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
@@ -45,12 +35,12 @@ buildPythonPackage rec {
     patchShebangs smartypants
   '';
 
-  meta = with lib; {
-    description = "Python with the SmartyPants";
+  meta = {
+    description = "Translate plain ASCII quotation marks and other characters into “smart” typographic HTML entities";
     homepage = "https://github.com/leohemsted/smartypants.py";
     changelog = "https://github.com/leohemsted/smartypants.py/blob/v${version}/CHANGES.rst";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ dotlambda ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ dotlambda ];
     mainProgram = "smartypants";
   };
 }
