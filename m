From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python31{1,2}Packages.subliminal: reformat expression a bit
Date: Wed, 07 Aug 2024 21:47:51 +0000
Message-ID: <333098.patch.8c07271c4f49@nixpkgs.nixlore.dev>
In-Reply-To: <333098@nixpkgs.nixlore.dev>
References: <333098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333098/commits/8c07271c4f49457ed665fb81a087381db80b199e
X-GitHub-Login: abread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Don't use `with lib;` in all of meta scope.
- Group arguments with similar purpose together.
- Fix a small typo.
- Don't use `repo = pname` in src.
---
 .../python-modules/subliminal/default.nix     | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/subliminal/default.nix b/pkgs/development/python-modules/subliminal/default.nix
index d34a49f46ff1..60d1dbd24899 100644
--- a/pkgs/development/python-modules/subliminal/default.nix
+++ b/pkgs/development/python-modules/subliminal/default.nix
@@ -1,23 +1,25 @@
 {
   lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
   appdirs,
   babelfish,
   beautifulsoup4,
-  buildPythonPackage,
   chardet,
   click,
   dogpile-cache,
   enzyme,
-  fetchFromGitHub,
   guessit,
   pysrt,
-  pytestCheckHook,
-  pythonOlder,
   pytz,
   rarfile,
   requests,
   six,
   stevedore,
+
+  pytestCheckHook,
   sympy,
   vcrpy,
 }:
@@ -31,7 +33,7 @@ buildPythonPackage rec {
 
   src = fetchFromGitHub {
     owner = "Diaoul";
-    repo = pname;
+    repo = "subliminal";
     rev = "refs/tags/${version}";
     hash = "sha256-P4gVxKKCGKS3MC4F3yTAaOSv36TtdoYfrf61tBHg8VY=";
   };
@@ -59,15 +61,15 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    pytestCheckHook
     sympy
     vcrpy
-    pytestCheckHook
   ];
 
   pythonImportsCheck = [ "subliminal" ];
 
   disabledTests = [
-    # Tests rewuire network access
+    # Tests require network access
     "test_refine_video_metadata"
     "test_scan"
     "test_hash"
@@ -84,12 +86,12 @@ buildPythonPackage rec {
     "tests/test_legendastv.py"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Python library to search and download subtitles";
     homepage = "https://github.com/Diaoul/subliminal";
     changelog = "https://github.com/Diaoul/subliminal/blob/${version}/HISTORY.rst";
-    license = licenses.mit;
-    maintainers = with maintainers; [ doronbehar ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
     # Too many tests fail ever since a certain python-updates merge, see:
     # https://github.com/Diaoul/subliminal/issues/1062 . Disabling tests
     # alltogether may produce a not completly failing executable, but that
