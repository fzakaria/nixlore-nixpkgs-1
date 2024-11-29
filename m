From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rmscene: 0.5.0 -> 0.6.0
Date: Fri, 29 Nov 2024 19:52:26 +0000
Message-ID: <360209.patch.937d3c9fa0a1@nixpkgs.nixlore.dev>
In-Reply-To: <360209@nixpkgs.nixlore.dev>
References: <360209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360209/commits/937d3c9fa0a171040017af8b6eb3b2ef388fdd09
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ricklupton/rmscene/compare/v0.5.0...v0.6.0

Changelog: https://github.com/ricklupton/rmscene/blob/v0.6.0/README.md#changelog
---
 pkgs/development/python-modules/rmscene/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/rmscene/default.nix b/pkgs/development/python-modules/rmscene/default.nix
index 7da1d58a976d..f7c780f5238a 100644
--- a/pkgs/development/python-modules/rmscene/default.nix
+++ b/pkgs/development/python-modules/rmscene/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "rmscene";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -19,17 +19,17 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ricklupton";
     repo = "rmscene";
-    rev = "v${version}";
-    hash = "sha256-uIvoKdW7caOfc8OEGIcyDwyos9NLwtZ++CeZdUO/G8M=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-BnTr3rLehP5uhzXWXKPaXcJCWW2ofk5N8amqoEUmlWo=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
   ];
 
   pythonRelaxDeps = [ "packaging" ];
 
-  propagatedBuildInputs = [ packaging ];
+  dependencies = [ packaging ];
 
   pythonImportsCheck = [ "rmscene" ];
 
