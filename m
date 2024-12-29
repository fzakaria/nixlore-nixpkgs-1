From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.spacy-pkuseg: refactor
Date: Sun, 29 Dec 2024 18:52:42 +0000
Message-ID: <369211.patch.cbd5d13c0345@nixpkgs.nixlore.dev>
In-Reply-To: <369211@nixpkgs.nixlore.dev>
References: <369211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369211/commits/cbd5d13c03452cb4dd372419e3d40e0f8f3b7954
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spacy-pkuseg/default.nix        | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/spacy-pkuseg/default.nix b/pkgs/development/python-modules/spacy-pkuseg/default.nix
index dc5b70e240f5..a71f1dd6dc61 100644
--- a/pkgs/development/python-modules/spacy-pkuseg/default.nix
+++ b/pkgs/development/python-modules/spacy-pkuseg/default.nix
@@ -2,8 +2,8 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  isPy3k,
   cython,
+  setuptools,
   numpy,
   srsly,
 }:
@@ -11,9 +11,7 @@
 buildPythonPackage rec {
   pname = "spacy-pkuseg";
   version = "1.0.0";
-  format = "setuptools";
-
-  disabled = !isPy3k;
+  pyproject = true;
 
   src = fetchPypi {
     inherit version;
@@ -25,9 +23,13 @@ buildPythonPackage rec {
   # recognizes some non-tests as tests and fails.
   doCheck = false;
 
-  nativeBuildInputs = [ cython ];
+  build-system = [
+    cython
+    numpy
+    setuptools
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
     srsly
   ];
