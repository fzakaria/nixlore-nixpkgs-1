From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.openai: 1.57.4 -> 1.58.1
Date: Tue, 17 Dec 2024 21:47:42 +0000
Message-ID: <366011.patch.0a364816ee7c@nixpkgs.nixlore.dev>
In-Reply-To: <366011@nixpkgs.nixlore.dev>
References: <366011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366011/commits/0a364816ee7c5401b4812a06eb484a944d1150b3
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openai/openai-python/compare/refs/tags/v1.57.4...v1.58.1

Changelog: https://github.com/openai/openai-python/releases/tag/v1.58.1
---
 pkgs/development/python-modules/openai/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index bb1884fc03ba..e86812f1ee10 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -21,6 +21,7 @@
   numpy,
   pandas,
   pandas-stubs,
+  websockets,
 
   # check deps
   pytestCheckHook,
@@ -35,7 +36,7 @@
 
 buildPythonPackage rec {
   pname = "openai";
-  version = "1.57.4";
+  version = "1.58.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -44,7 +45,7 @@ buildPythonPackage rec {
     owner = "openai";
     repo = "openai-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-djYvHEIieJPak8EY7c5hhMhTzxm/Prc4RSfrFjzHqI4=";
+    hash = "sha256-QK0NNMJM4sj4u8nlNPBBQpqV0pBYUMcSwKqhna5q10c=";
   };
 
   build-system = [
@@ -61,7 +62,7 @@ buildPythonPackage rec {
     sniffio
     tqdm
     typing-extensions
-  ];
+  ] ++ optional-dependencies.realtime;
 
   optional-dependencies = {
     datalib = [
@@ -69,6 +70,9 @@ buildPythonPackage rec {
       pandas
       pandas-stubs
     ];
+    realtime = [
+      websockets
+    ];
   };
 
   pythonImportsCheck = [ "openai" ];
