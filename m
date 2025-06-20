From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] strictdoc: 0.0.58 -> 0.9.1
Date: Fri, 20 Jun 2025 07:32:25 +0000
Message-ID: <418354.patch.272a1f92dc39@nixpkgs.nixlore.dev>
In-Reply-To: <418354@nixpkgs.nixlore.dev>
References: <418354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418354/commits/272a1f92dc39416e40e094dd39821721b8f3981b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/strictdoc-project/strictdoc/compare/refs/tags/0.0.58...refs/tags/0.9.1

Changelog: https://github.com/strictdoc-project/strictdoc/blob/refs/tags/0.9.1/CHANGELOG.md
---
 pkgs/by-name/st/strictdoc/package.nix | 36 ++++++++++++++++++---------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/st/strictdoc/package.nix b/pkgs/by-name/st/strictdoc/package.nix
index 3427cfc838cb..62d183a9a99d 100644
--- a/pkgs/by-name/st/strictdoc/package.nix
+++ b/pkgs/by-name/st/strictdoc/package.nix
@@ -6,41 +6,53 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "strictdoc";
-  version = "0.0.58";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strictdoc-project";
     repo = "strictdoc";
     tag = version;
-    hash = "sha256-0X74Lv25pUdOUgQzqQU6p+fjuxhC/JqfKEFI7c5t67U=";
+    hash = "sha256-hT7QlJZRilC7GeX96mS2g99rvKYmiO+09AZ/IZL+S/o=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     python3.pkgs.hatchling
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     beautifulsoup4
+    datauri
     docutils
     fastapi
     graphviz
+    # This software is licensed under the Apache License, Version 2.0
+    # when used within the StrictDoc project.
+    # https://github.com/mettta/html2pdf4doc_python/blob/04d9f3f1af33e592c168036d8b1b174b35a5872b/LICENSE#L1
+    (html2pdf4doc.overrideAttrs (oldAttrs: {
+      meta.license = lib.licenses.asl20;
+    }))
     html5lib
     jinja2
+    lark
     lxml
+    openpyxl
     pybtex
     pygments
-    datauri
     python-multipart
-    selenium
-    requests
-    spdx-tools
-    webdriver-manager
     reqif
+    requests
+    robotframework
+    selenium
     setuptools
+    spdx-tools
     textx
     toml
+    tree-sitter
+    tree-sitter-grammars.tree-sitter-cpp
+    tree-sitter-grammars.tree-sitter-python
     uvicorn
+    webdriver-manager
     websockets
     xlrd
     xlsxwriter
@@ -66,12 +78,12 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "strictdoc" ];
 
-  meta = with lib; {
+  meta = {
     description = "Software for technical documentation and requirements management";
     homepage = "https://github.com/strictdoc-project/strictdoc";
     changelog = "https://github.com/strictdoc-project/strictdoc/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ yuu ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ yuu ];
     mainProgram = "strictdoc";
   };
 }
