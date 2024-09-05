From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pdfminer-six: fix `TypeError: 'PDFObjRef' object is not iterable`
Date: Thu, 05 Sep 2024 22:04:56 +0000
Message-ID: <339919.patch.5410e1e73d94@nixpkgs.nixlore.dev>
In-Reply-To: <339919@nixpkgs.nixlore.dev>
References: <339919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339919/commits/5410e1e73d947944fc24a03cae8250be1cd36f30
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes upstream issue
https://github.com/pdfminer/pdfminer.six/issues/1004 and the build of
python3Packages.pdfplumber.
---
 .../python-modules/pdfminer-six/default.nix        | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/python-modules/pdfminer-six/default.nix b/pkgs/development/python-modules/pdfminer-six/default.nix
index 1f736189e85c..56ff16b94fe8 100644
--- a/pkgs/development/python-modules/pdfminer-six/default.nix
+++ b/pkgs/development/python-modules/pdfminer-six/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   cryptography,
   charset-normalizer,
   pythonOlder,
@@ -26,6 +27,13 @@ buildPythonPackage rec {
   };
 
   patches = [
+    # https://github.com/pdfminer/pdfminer.six/pull/1027
+    (fetchpatch2 {
+      name = "fix-dereference-MediaBox.patch";
+      url = "https://github.com/pdfminer/pdfminer.six/pull/1027/commits/ad101c152c71431a21bfa5a8dbe33b3ba385ceec.patch?full_index=1";
+      excludes = [ "CHANGELOG.md" ];
+      hash = "sha256-fsSXvN92MVtNFpAst0ctvGrbxVvoe4Nyz4wMZqJ1aw8=";
+    })
     (substituteAll {
       src = ./disable-setuptools-git-versioning.patch;
       inherit version;
@@ -52,6 +60,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  disabledTests = [
+    # The binary file samples/contrib/issue-1004-indirect-mediabox.pdf is
+    # stripped from fix-dereference-MediaBox.patch.
+    "test_contrib_issue_1004_mediabox"
+  ];
+
   passthru = {
     tests = {
       inherit ocrmypdf;
