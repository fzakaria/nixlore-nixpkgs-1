From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Wed, 14 Aug 2024 22:07:11 +0000
Message-ID: <334715.patch.208b7bb36e8e@nixpkgs.nixlore.dev>
In-Reply-To: <334715@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715/commits/208b7bb36e8e0d9b14d412b32431ba7ea7e7b9fc
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/langchain-ai/langchain/compare/refs/tags/langchain==0.2.9...langchain==0.2.14

Changelog:
https://github.com/langchain-ai/langchain/releases/tag/v0.2.14
---
 pkgs/development/python-modules/langchain/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 8475a6bbbce5..249e1d74fdd7 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "langchain";
-  version = "0.2.9";
+  version = "0.2.14";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     owner = "langchain-ai";
     repo = "langchain";
     rev = "refs/tags/langchain==${version}";
-    hash = "sha256-HSr1watEDC28SZTsJWbXGrZsQd0O/wgxmj7pTsxMBOA=";
+    hash = "sha256-dgXcZu7dtmwlXp8dzHSNfbBnK7RWvrSwqYELm1fczzc=";
   };
 
   sourceRoot = "${src.name}/libs/langchain";
@@ -54,7 +54,6 @@ buildPythonPackage rec {
     langchain-core
     langchain-text-splitters
     langsmith
-    numpy
     pydantic
     pyyaml
     requests
@@ -62,6 +61,10 @@ buildPythonPackage rec {
     tenacity
   ] ++ lib.optionals (pythonOlder "3.11") [ async-timeout ];
 
+  optional-dependencies = {
+    numpy = [ numpy ];
+  };
+
   nativeCheckInputs = [
     freezegun
     lark
