From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python312Packages.langchain-community: 0.2.7 -> 0.2.12
Date: Wed, 14 Aug 2024 22:07:09 +0000
Message-ID: <334715.patch.5ae444326911@nixpkgs.nixlore.dev>
In-Reply-To: <334715@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715/commits/5ae444326911f1f3d555d3ca7280d5975164ddb8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-community==0.2.7...langchain-community==0.2.12

Changelog:
https://github.com/langchain-ai/langchain/releases/tag/langchain-community==0.2.12
---
 .../python-modules/langchain-community/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
index 78150a083a16..9bb38f66f7b4 100644
--- a/pkgs/development/python-modules/langchain-community/default.nix
+++ b/pkgs/development/python-modules/langchain-community/default.nix
@@ -29,7 +29,7 @@
 
 buildPythonPackage rec {
   pname = "langchain-community";
-  version = "0.2.7";
+  version = "0.2.12";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     owner = "langchain-ai";
     repo = "langchain";
     rev = "refs/tags/langchain-community==${version}";
-    hash = "sha256-r0YSJkYPcwjHyw1xST5Zrgg9USjN9GOsvhV97imSFCQ=";
+    hash = "sha256-HsKWGiWA6uKmRQOMw3efXkjwbBuvDHhf5waNvnvBdG4=";
   };
 
   sourceRoot = "${src.name}/libs/community";
@@ -58,7 +58,6 @@ buildPythonPackage rec {
     langchain-core
     langchain
     langsmith
-    numpy
     pyyaml
     requests
     sqlalchemy
@@ -67,6 +66,7 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     cli = [ typer ];
+    numpy = [ numpy ];
   };
 
   pythonImportsCheck = [ "langchain_community" ];
