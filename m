From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cohere: 5.11.0 -> 5.11.1
Date: Fri, 18 Oct 2024 21:06:57 +0000
Message-ID: <349631.patch.346b6ef4d9ca@nixpkgs.nixlore.dev>
In-Reply-To: <349631@nixpkgs.nixlore.dev>
References: <349631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349631/commits/346b6ef4d9cab3c082124ca0b6b791c0c102f2c0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cohere-ai/cohere-python/compare/refs/tags/5.11.0...5.11.1

Changelog: https://github.com/cohere-ai/cohere-python/releases/tag/5.11.1
---
 pkgs/development/python-modules/cohere/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cohere/default.nix b/pkgs/development/python-modules/cohere/default.nix
index 90b3423ac353..9c28b1abc040 100644
--- a/pkgs/development/python-modules/cohere/default.nix
+++ b/pkgs/development/python-modules/cohere/default.nix
@@ -7,7 +7,6 @@
   poetry-core,
 
   # dependencies
-  boto3,
   fastavro,
   httpx,
   httpx-sse,
@@ -15,7 +14,6 @@
   pydantic,
   pydantic-core,
   requests,
-  sagemaker,
   tokenizers,
   types-requests,
   typing-extensions,
@@ -23,20 +21,19 @@
 
 buildPythonPackage rec {
   pname = "cohere";
-  version = "5.11.0";
+  version = "5.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cohere-ai";
     repo = "cohere-python";
     rev = "refs/tags/${version}";
-    hash = "sha256-KhONCdIGKYbIcFG+zv6uXSiX+crsmgPZUU+5NsSWaA8=";
+    hash = "sha256-3fYc0jOfmQ8wnKb5JZY+fXoN+8dXhJi5bj2TJHJaOEo=";
   };
 
   build-system = [ poetry-core ];
 
   dependencies = [
-    boto3
     fastavro
     httpx
     httpx-sse
@@ -44,7 +41,6 @@ buildPythonPackage rec {
     pydantic
     pydantic-core
     requests
-    sagemaker
     tokenizers
     types-requests
     typing-extensions
