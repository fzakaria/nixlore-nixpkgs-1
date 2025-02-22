From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pip: 24.0 -> 25.0.1
Date: Sat, 22 Feb 2025 16:42:47 +0000
Message-ID: <384289.patch.1d2ff2e0b526@nixpkgs.nixlore.dev>
In-Reply-To: <384289@nixpkgs.nixlore.dev>
References: <384289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384289/commits/1d2ff2e0b5266ce0092b62605c51abd8717e4c44
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pip/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index eb946a955c67..8f4269b523fd 100644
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
-      repo = pname;
+      repo = "pip";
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
