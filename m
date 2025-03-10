From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.enlighten: 1.13.0 -> 1.14.0
Date: Mon, 10 Mar 2025 12:20:12 +0000
Message-ID: <388674.patch.986d046ca8df@nixpkgs.nixlore.dev>
In-Reply-To: <388674@nixpkgs.nixlore.dev>
References: <388674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388674/commits/986d046ca8df02da4c731088f6a77502c0f28847
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Rockhopper-Technologies/enlighten/releases/tag/1.14.0
---
 .../python-modules/enlighten/default.nix       | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/enlighten/default.nix b/pkgs/development/python-modules/enlighten/default.nix
index e927966efab2..c16218d76254 100644
--- a/pkgs/development/python-modules/enlighten/default.nix
+++ b/pkgs/development/python-modules/enlighten/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchPypi,
   blessed,
@@ -11,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "enlighten";
-  version = "1.13.0";
+  version = "1.14.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-7nGNqsaHPIP9Nwa8532kcsd2pR4Nb1+G9+YeJ/mtFmo=";
+    hash = "sha256-qfpY4o5i3+9wg5D+6w7jxOZHgsACdGqUhzOQ/sF3/v4=";
   };
 
   propagatedBuildInputs = [
@@ -30,19 +29,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "enlighten" ];
 
-  disabledTests =
-    [
-      # AssertionError: <_io.TextIOWrapper name='<stdout>' mode='w' encoding='utf-8'> is not...
-      "test_init"
-      # AssertionError: Invalid format specifier (deprecated since prefixed 0.4.0)
-      "test_floats_prefixed"
-      "test_subcounter_prefixed"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # https://github.com/Rockhopper-Technologies/enlighten/issues/44
-      "test_autorefresh"
-    ];
-
   meta = {
     description = "Enlighten Progress Bar for Python Console Apps";
     homepage = "https://github.com/Rockhopper-Technologies/enlighten";
