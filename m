From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.courlan: 1.4.0 -> 1.5.0
Date: Fri, 11 Dec 2026 23:29:53 +0000
Message-ID: <601086.patch.c2b3573fddd1@nixpkgs.nixlore.dev>
In-Reply-To: <601086@nixpkgs.nixlore.dev>
References: <601086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601086/commits/c2b3573fddd19ec5bfba438b2e090b176f3787da
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adbar/courlan/compare/v1.4.0...v1.5.0

Changelog: https://github.com/adbar/courlan/blob/v1.5.0/HISTORY.md
---
 .../python-modules/courlan/default.nix        | 33 ++++---------------
 1 file changed, 6 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/python-modules/courlan/default.nix b/pkgs/development/python-modules/courlan/default.nix
index 9e483cfe413c..d936516d82bf 100644
--- a/pkgs/development/python-modules/courlan/default.nix
+++ b/pkgs/development/python-modules/courlan/default.nix
@@ -3,13 +3,10 @@
   buildPythonPackage,
   fetchFromGitHub,
 
-  # build-system,
+  # build-system
   setuptools,
 
   # dependencies
-  babel,
-  langcodes,
-  tld,
   urllib3,
 
   # tests
@@ -19,37 +16,22 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "courlan";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adbar";
     repo = "courlan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hDbeAd/gil6S8zggBjmrDmnW3DMMdRvG1vULuhYA1zc=";
+    hash = "sha256-9noxPEbIV+ZlPwqriAzV0DxpxsYfTQ8prRvxBxsoHgg=";
   };
 
-  # Tests try to write to /tmp directly. use $TMPDIR instead.
-  postPatch =
-    let
-      courlanBinPath = "${placeholder "out"}/bin/courlan";
-    in
-    ''
-      substituteInPlace tests/unit_tests.py \
-        --replace-fail \
-          'assert os.system("courlan --help") == 0' \
-          'assert subprocess.run(["${courlanBinPath}", "--help"]).returncode == 0' \
-        --replace-fail \
-          'courlan_bin = "courlan"' \
-          'courlan_bin = "${courlanBinPath}"'
-    '';
-
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "urllib3"
+  ];
   dependencies = [
-    babel
-    langcodes
-    tld
     urllib3
   ];
 
@@ -58,9 +40,6 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  # disable tests that require an internet connection
-  disabledTests = [ "test_urlcheck" ];
-
   pythonImportsCheck = [ "courlan" ];
 
   __darwinAllowLocalNetworking = true;
