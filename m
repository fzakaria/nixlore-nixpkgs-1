From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.unstructured: add all-docs optional dep
Date: Mon, 16 Dec 2024 15:47:31 +0000
Message-ID: <365635.patch.0f5732df0005@nixpkgs.nixlore.dev>
In-Reply-To: <365635@nixpkgs.nixlore.dev>
References: <365635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365635/commits/0f5732df00050b9d704cd4f626c44db580a882e6
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unstructured/default.nix            | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/unstructured/default.nix b/pkgs/development/python-modules/unstructured/default.nix
index 64c1c7584264..ee50e19cea93 100644
--- a/pkgs/development/python-modules/unstructured/default.nix
+++ b/pkgs/development/python-modules/unstructured/default.nix
@@ -182,7 +182,8 @@ buildPythonPackage {
     wrapt
   ];
 
-  optional-dependencies = {
+  optional-dependencies = rec {
+    all-docs = csv ++ docx ++ epub ++ pdf ++ req-markdown ++ odt ++ org ++ pptx ++ xlsx;
     csv = [
       numpy
       pandas
@@ -196,7 +197,7 @@ buildPythonPackage {
       typing-extensions
     ];
     epub = [ pypandoc ];
-    markdown = [
+    req-markdown = [
       importlib-metadata
       markdown
       zipp
@@ -207,9 +208,12 @@ buildPythonPackage {
       python-docx
       typing-extensions
     ];
+    org = [
+      pypandoc
+    ];
     paddleocr = [
       opencv-python
-      paddlepaddle
+      # paddlepaddle # 3.12 not supported for now
       pdf2image
       # unstructured-paddleocr
     ];
