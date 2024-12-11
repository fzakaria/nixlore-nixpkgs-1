From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.calmjs-parse: 1.3.1 -> 1.3.2
Date: Wed, 11 Dec 2024 23:59:35 +0000
Message-ID: <364397.patch.c601773a25a7@nixpkgs.nixlore.dev>
In-Reply-To: <364397@nixpkgs.nixlore.dev>
References: <364397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364397/commits/c601773a25a72c873ffc5edaa67881ebf7713784
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/calmjs/calmjs.parse/compare/1.3.1...1.3.2

Changelog: https://github.com/calmjs/calmjs.parse/blob/1.3.2/CHANGES.rst
---
 .../python-modules/calmjs-parse/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/calmjs-parse/default.nix b/pkgs/development/python-modules/calmjs-parse/default.nix
index 362cc368dc57..16722ff9d01d 100644
--- a/pkgs/development/python-modules/calmjs-parse/default.nix
+++ b/pkgs/development/python-modules/calmjs-parse/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "calmjs-parse";
-  version = "1.3.1";
+  version = "1.3.2";
 
   pyproject = true;
 
@@ -17,17 +17,17 @@ buildPythonPackage rec {
     owner = "calmjs";
     repo = "calmjs.parse";
     rev = version;
-    hash = "sha256-xph+NuTkWfW0t/1vxWBSgsjU7YHQMnsm/W/XdkAnl7I=";
+    hash = "sha256-+tel9AJFaKqsuSjqS1KPyRjO6iU7V90ECSEYLBdfqZU=";
   };
 
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "env['PYTHONPATH'] = 'src'" "env['PYTHONPATH'] += ':src'"
+      --replace-fail "env['PYTHONPATH'] = 'src'" "env['PYTHONPATH'] += ':src'"
   '';
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     setuptools
     ply
   ];
