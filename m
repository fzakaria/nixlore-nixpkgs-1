From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.tree-sitter-grammars: fix setup.py deprecation warning
Date: Thu, 26 Jun 2025 10:52:23 +0000
Message-ID: <420196.patch.cc85803943a7@nixpkgs.nixlore.dev>
In-Reply-To: <420196@nixpkgs.nixlore.dev>
References: <420196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420196/commits/cc85803943a70f47efbb1ef9c7d52271262cd5f3
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tree-sitter-grammars/default.nix        | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
index c385aa1db3f8..8abe7bae8221 100644
--- a/pkgs/development/python-modules/tree-sitter-grammars/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
+  setuptools,
   pytestCheckHook,
   tree-sitter,
   symlinkJoin,
@@ -27,6 +27,8 @@ in
 buildPythonPackage {
   inherit version;
   pname = drvPrefix;
+  pyproject = true;
+  build-system = [ setuptools ];
 
   src = symlinkJoin {
     name = "${drvPrefix}-source";
@@ -118,13 +120,12 @@ buildPythonPackage {
         classifiers = [
           "Development Status :: 4 - Beta",
           "Intended Audience :: Developers",
-          "License :: OSI Approved :: MIT License",
           "Topic :: Software Development :: Compilers",
           "Topic :: Text Processing :: Linguistic",
         ]
 
         requires-python = ">=3.8"
-        license.text = "MIT"
+        license = "MIT"
         readme = "README.md"
 
         [project.optional-dependencies]
