From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.poetry-core: 1.9.0 -> 1.9.1
Date: Mon, 14 Oct 2024 19:32:26 +0000
Message-ID: <348606.patch.1e0c66b48498@nixpkgs.nixlore.dev>
In-Reply-To: <348606@nixpkgs.nixlore.dev>
References: <348606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348606/commits/1e0c66b484985aca98f26a911b2bb4437a46675b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-poetry/poetry-core/compare/1.9.0...1.9.1

Changelog: https://github.com/python-poetry/poetry-core/blob/1.9.1/CHANGELOG.md
---
 .../python-modules/poetry-core/default.nix    | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/poetry-core/default.nix b/pkgs/development/python-modules/poetry-core/default.nix
index 17a49034d20d..e3a0ffe1e75c 100644
--- a/pkgs/development/python-modules/poetry-core/default.nix
+++ b/pkgs/development/python-modules/poetry-core/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   pythonOlder,
   build,
   git,
@@ -16,26 +15,18 @@
 
 buildPythonPackage rec {
   pname = "poetry-core";
-  version = "1.9.0";
-  format = "pyproject";
+  version = "1.9.1";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "python-poetry";
-    repo = pname;
-    rev = version;
-    hash = "sha256-vvwKbzGlvv2LTbXfJxQVM3nUXFGntgJxsku6cbRxCzw=";
+    repo = "poetry-core";
+    rev = "refs/tags/${version}";
+    hash = "sha256-L8lR9sUdRYqjkDCQ0XHXZm5X6xD40t1gxlGiovvb/+8=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "python-3.12.6.patch";
-      url = "https://github.com/python-poetry/poetry-core/commit/bd1ce358dec403c66e62176b11bfad77a51aacfd.patch";
-      hash = "sha256-dl2xTsn0nNAGJKNmgNPXlaeJOs1gNfDeQMJnD7EnKB4=";
-    })
-  ];
-
   nativeCheckInputs = [
     build
     git
