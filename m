From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python312Packages.docling-core: add semchunk dependency
Date: Wed, 05 Feb 2025 14:32:11 +0000
Message-ID: <379628.patch.578ed25cac03@nixpkgs.nixlore.dev>
In-Reply-To: <379628@nixpkgs.nixlore.dev>
References: <379628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379628/commits/578ed25cac039a811af856d891877d2279a694b1
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also allows to enable tests back again.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 .../python-modules/docling-core/default.nix            | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
index 0a29b1402a78..8bd85f73a9a8 100644
--- a/pkgs/development/python-modules/docling-core/default.nix
+++ b/pkgs/development/python-modules/docling-core/default.nix
@@ -11,6 +11,7 @@
   pydantic,
   tabulate,
   pyyaml,
+  semchunk,
   typing-extensions,
   transformers,
   typer,
@@ -46,7 +47,7 @@ buildPythonPackage rec {
     pyyaml
     typing-extensions
     transformers
-    # semchunk
+    semchunk
     typer
     latex2mathml
   ];
@@ -59,14 +60,17 @@ buildPythonPackage rec {
     "docling_core"
   ];
 
-  doCheck = false;
-
   nativeCheckInputs = [
     jsondiff
     pytestCheckHook
     requests
   ];
 
+  disabledTestPaths = [
+    # attempts to download models
+    "test/test_hybrid_chunker.py"
+  ];
+
   meta = {
     changelog = "https://github.com/DS4SD/docling-core/blob/${src.tag}/CHANGELOG.md";
     description = "Python library to define and validate data types in Docling";
