From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python313Packages.pip: 24.0 -> 25.0.1
Date: Tue, 04 Mar 2025 01:45:29 +0000
Message-ID: <386892.patch.be4d27febe77@nixpkgs.nixlore.dev>
In-Reply-To: <386892@nixpkgs.nixlore.dev>
References: <386892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386892/commits/be4d27febe7776aac010f1ce11e1ff1f60f09bdd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://pip.pypa.io/en/stable/news/#v25-0-1
---
 pkgs/development/python-modules/pip/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index eb946a955c67..fb3cce10c235 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -10,6 +10,7 @@
 
   # docs
   sphinx,
+  sphinx-issues,
 
   # checks
   freezegun,
@@ -30,14 +31,14 @@
 let
   self = buildPythonPackage rec {
     pname = "pip";
-    version = "24.0";
+    version = "25.0.1";
     format = "pyproject";
 
     src = fetchFromGitHub {
       owner = "pypa";
       repo = pname;
       tag = version;
-      hash = "sha256-yojk2T5wuPkS1OKusilj253AT+xyKwXCWKBNUEH2Mgo=";
+      hash = "sha256-V069rAL6U5KBnSc09LRCu0M7qQCH5NbMghVttlmIoRY=";
     };
 
     postPatch = ''
@@ -53,6 +54,7 @@ let
 
       # docs
       sphinx
+      sphinx-issues
     ];
 
     outputs = [
@@ -69,7 +71,7 @@ let
       # sphinx.ext.intersphinx requires network connection or packaged object.inv files for python and pypug
       # sphinxcontrib.towncrier is not currently packaged
       for ext in sphinx.ext.intersphinx sphinx_copybutton sphinx_inline_tabs sphinxcontrib.towncrier myst_parser; do
-        substituteInPlace html/conf.py --replace '"'$ext'",' ""
+        substituteInPlace html/conf.py --replace-fail '"'$ext'",' ""
       done
 
       PYTHONPATH=$src/src:$PYTHONPATH sphinx-build -v \
