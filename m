From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python312Packages.langchain-chroma: 0.1.4 -> 0.2.0
Date: Wed, 22 Jan 2025 12:28:19 +0000
Message-ID: <375812.patch.028911329113@nixpkgs.nixlore.dev>
In-Reply-To: <375812@nixpkgs.nixlore.dev>
References: <375812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375812/commits/0289113291133d2fed64dc545dd3ebd04e352a36
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-chroma==0.1.4...langchain-chroma==0.2.0

Changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-chroma==0.2.0
---
 .../python-modules/langchain-chroma/default.nix     | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-chroma/default.nix b/pkgs/development/python-modules/langchain-chroma/default.nix
index 21ba3040692f..a9edede538b5 100644
--- a/pkgs/development/python-modules/langchain-chroma/default.nix
+++ b/pkgs/development/python-modules/langchain-chroma/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   chromadb,
   langchain-core,
+  langchain-tests,
   numpy,
   poetry-core,
   pytestCheckHook,
@@ -12,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-chroma";
-  version = "0.1.4";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-chroma==${version}";
-    hash = "sha256-pU7H8OYXa+JjdkSO36xESPI6r3xA+9cFXxeJnfpYuHc=";
+    hash = "sha256-9YxWLc8SaxTl7LwbK0FGzl2WtkWJzTHxm3VRYFGB5To=";
   };
 
   sourceRoot = "${src.name}/libs/partners/chroma";
@@ -28,20 +29,18 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
-  pythonRelaxDeps = [
-    "chromadb"
-    "numpy"
-  ];
+  pythonRelaxDeps = [ "numpy" ];
 
   dependencies = [
-    langchain-core
     chromadb
+    langchain-core
     numpy
   ];
 
   pythonImportsCheck = [ "langchain_chroma" ];
 
   nativeCheckInputs = [
+    langchain-tests
     pytest-asyncio
     pytestCheckHook
   ];
