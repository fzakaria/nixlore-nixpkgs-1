From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.photutils: 1.13.0 -> 2.0.0
Date: Tue, 15 Oct 2024 08:56:45 +0000
Message-ID: <348735.patch.3cb2f6ce77f4@nixpkgs.nixlore.dev>
In-Reply-To: <348735@nixpkgs.nixlore.dev>
References: <348735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348735/commits/3cb2f6ce77f474a84bac1345f676a2df765b9725
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/astropy/photutils/blob/2.0.0/CHANGES.rst
---
 pkgs/development/python-modules/photutils/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/photutils/default.nix b/pkgs/development/python-modules/photutils/default.nix
index 9f736b9ca2e1..dec5ef583222 100644
--- a/pkgs/development/python-modules/photutils/default.nix
+++ b/pkgs/development/python-modules/photutils/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "photutils";
-  version = "1.13.0";
+  version = "2.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -32,12 +32,12 @@ buildPythonPackage rec {
     owner = "astropy";
     repo = "photutils";
     rev = "refs/tags/${version}";
-    hash = "sha256-J1i1H7AfQdiUIyBpgJK3dkH6C8MoEOwug4YQP+NEPbk=";
+    hash = "sha256-slrg1iByOhW1jiSG7nKHWj0ZSOP8v3LhCCr+DLLspKM=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "'numpy>=2.0.0rc1'," ""
+      --replace-fail "'numpy>=2.0.0'," ""
   '';
 
   build-system = [
@@ -55,6 +55,7 @@ buildPythonPackage rec {
   dependencies = [
     astropy
     numpy
+    scipy
   ];
 
   optional-dependencies = {
@@ -65,7 +66,6 @@ buildPythonPackage rec {
       rasterio
       scikit-image
       scikit-learn
-      scipy
       shapely
       tqdm
     ];
