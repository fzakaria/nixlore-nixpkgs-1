From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gensim: pin numpy to v1
Date: Sun, 03 Nov 2024 13:05:05 +0000
Message-ID: <353367.patch.c69bccb9b7f7@nixpkgs.nixlore.dev>
In-Reply-To: <353367@nixpkgs.nixlore.dev>
References: <353367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353367/commits/c69bccb9b7f7ba7682eceb1ad8ab76d76324d43b
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gensim/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/gensim/default.nix b/pkgs/development/python-modules/gensim/default.nix
index df33dd58b5de..5d63fc7bbe34 100644
--- a/pkgs/development/python-modules/gensim/default.nix
+++ b/pkgs/development/python-modules/gensim/default.nix
@@ -6,7 +6,7 @@
   setuptools,
   fetchFromGitHub,
   mock,
-  numpy,
+  numpy_1,
   scipy,
   smart-open,
   pyemd,
@@ -34,13 +34,13 @@ buildPythonPackage rec {
 
   build-system = [
     cython
-    oldest-supported-numpy
+    (oldest-supported-numpy.override { numpy = numpy_1; })
     setuptools
   ];
 
   dependencies = [
     smart-open
-    numpy
+    numpy_1
     scipy
   ];
 
@@ -50,9 +50,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  pythonRelaxDeps = [
-    "scipy"
-  ];
+  pythonRelaxDeps = [ "scipy" ];
 
   pythonImportsCheck = [ "gensim" ];
 
