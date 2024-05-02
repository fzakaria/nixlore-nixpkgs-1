From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.htseq: 0.12.4 -> 2.0.4
Date: Thu, 02 May 2024 09:38:09 +0000
Message-ID: <308478.patch.586d563fe2f6@nixpkgs.nixlore.dev>
In-Reply-To: <308478@nixpkgs.nixlore.dev>
References: <308478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308478/commits/586d563fe2f611d3eb1bfe6fbbbabee4dfceefa1
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/htseq/htseq/compare/release_0.12.4...release_2.0.4
---
 .../python-modules/htseq/default.nix          | 61 +++++++++++++------
 1 file changed, 43 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/htseq/default.nix b/pkgs/development/python-modules/htseq/default.nix
index 6e36c7dd53de..caa47f5197d6 100644
--- a/pkgs/development/python-modules/htseq/default.nix
+++ b/pkgs/development/python-modules/htseq/default.nix
@@ -2,41 +2,67 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
+  swig,
   cython,
+  matplotlib,
   numpy,
+  pandas,
   pysam,
-  matplotlib,
-  python,
-  isPy27,
-  isPy3k,
+  setuptools,
+  pytestCheckHook,
   nix-update-script,
 }:
 buildPythonPackage rec {
-  version = "0.12.4";
-  format = "setuptools";
   pname = "htseq";
+  version = "2.0.4";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "htseq";
     repo = "htseq";
     rev = "release_${version}";
-    sha256 = "0y7vh249sljqjnv81060w4xkdx6f1y5zdqkh38yk926x6v9riijm";
+    hash = "sha256-7ocrmuj9LOtPz9XbI5rKGcdE5JbFz/pZh00Nie65XxE=";
   };
 
-  nativeBuildInputs = [ cython ];
-  propagatedBuildInputs = [
+  patches = [
+    # https://github.com/htseq/htseq/pull/84
+    (fetchpatch {
+      name = "replace-distutils-with-sysconfig.patch";
+      url = "https://github.com/htseq/htseq/commit/f0f1e464ee9aee56f0b44f905e7b3355b0bb8f29.patch";
+      hash = "sha256-yDYkXCPy+YFgnk1rnXwCB998aZwVd5nJeejZIgeEzAo=";
+     })
+  ];
+
+  nativeBuildInputs = [ swig ];
+
+  build-system = [
+    cython
     numpy
     pysam
-    matplotlib
+    setuptools
   ];
 
-  checkPhase =
-    lib.optionalString isPy27 ''
-      ${python.interpreter} python2/test/test_general.py
-    ''
-    + lib.optionalString isPy3k ''
-      ${python.interpreter} python3/test/test_general.py
-    '';
+  dependencies = [
+    numpy
+    pysam
+  ];
+
+  optional-dependencies = {
+    htseq-qa = [ matplotlib ];
+  };
+
+  pythonImportsCheck = [ "HTSeq" ];
+
+  nativeCheckInputs = [
+    pandas
+    pytestCheckHook
+  ] ++ optional-dependencies.htseq-qa;
+
+  preCheck = ''
+    rm -r src HTSeq
+    export PATH=$out/bin:$PATH
+  '';
 
   passthru.updateScript = nix-update-script {
     extraArgs = [
@@ -49,6 +75,5 @@ buildPythonPackage rec {
     homepage = "https://htseq.readthedocs.io/";
     description = "A framework to work with high-throughput sequencing data";
     maintainers = with maintainers; [ unode ];
-    platforms = platforms.unix;
   };
 }
