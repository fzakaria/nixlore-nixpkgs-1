From: "puzzlewolf" <nixos@nora.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] strictdoc: 0.0.58 -> 0.9.3
Date: Thu, 10 Jul 2025 16:47:32 +0000
Message-ID: <424100.patch.0a82d5d266d6@nixpkgs.nixlore.dev>
In-Reply-To: <424100@nixpkgs.nixlore.dev>
References: <424100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424100/commits/0a82d5d266d67bfc45c425cb15c6acdcd09bbb0f
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strictdoc/package.nix | 33 +++++++++++++++------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/st/strictdoc/package.nix b/pkgs/by-name/st/strictdoc/package.nix
index 3427cfc838cb..60dee552dbf3 100644
--- a/pkgs/by-name/st/strictdoc/package.nix
+++ b/pkgs/by-name/st/strictdoc/package.nix
@@ -6,41 +6,48 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "strictdoc";
-  version = "0.0.58";
+  version = "0.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strictdoc-project";
     repo = "strictdoc";
     tag = version;
-    hash = "sha256-0X74Lv25pUdOUgQzqQU6p+fjuxhC/JqfKEFI7c5t67U=";
+    hash = "sha256-3bZfyjylNrCK2UFXgCoNI/LckSa8FkVWD/kBopFIbec=";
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
+    html2pdf4doc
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
@@ -60,18 +67,16 @@ python3.pkgs.buildPythonApplication rec {
   pythonRelaxDeps = [
     "python-datauri"
     "xlsxwriter"
-    "lxml"
-    "textx"
   ];
 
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
