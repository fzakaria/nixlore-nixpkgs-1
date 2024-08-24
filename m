From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/39] python312Packages.rouge-score: modernize
Date: Sat, 24 Aug 2024 00:37:29 +0000
Message-ID: <336899.patch.617806be1521@nixpkgs.nixlore.dev>
In-Reply-To: <336899@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899/commits/617806be1521f1e799e01ebe4bd005ad19c44cfd
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rouge-score/default.nix            | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rouge-score/default.nix b/pkgs/development/python-modules/rouge-score/default.nix
index a63d958bdafe..adc543b1d907 100644
--- a/pkgs/development/python-modules/rouge-score/default.nix
+++ b/pkgs/development/python-modules/rouge-score/default.nix
@@ -3,6 +3,7 @@
   fetchPypi,
   fetchFromGitHub,
   buildPythonPackage,
+  setuptools,
   absl-py,
   nltk,
   numpy,
@@ -22,7 +23,7 @@ in
 buildPythonPackage rec {
   pname = "rouge-score";
   version = "0.1.2";
-  format = "setuptools";
+  pyproject = true;
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
@@ -35,10 +36,14 @@ buildPythonPackage rec {
   # the tar file from pypi doesn't come with the test data
   postPatch = ''
     substituteInPlace rouge_score/test_util.py \
-      --replace 'os.path.join(os.path.dirname(__file__), "testdata")' '"${testdata}/rouge/testdata/"'
+      --replace-fail \
+        'os.path.join(os.path.dirname(__file__), "testdata")' \
+        '"${testdata}/rouge/testdata/"'
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     absl-py
     nltk
     numpy
