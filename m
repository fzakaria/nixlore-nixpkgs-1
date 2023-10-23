From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311packages.jedi-language-server: 0.41.0 -> 0.41.1
Date: Mon, 23 Oct 2023 16:25:46 +0000
Message-ID: <262971.patch.4ffc9aadaba5@nixpkgs.nixlore.dev>
In-Reply-To: <262971@nixpkgs.nixlore.dev>
References: <262971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262971/commits/4ffc9aadaba57a06748a2fc0414efc9dd411f977
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jedi-language-server/default.nix    | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
index 10969de0673e..d6404de66aef 100644
--- a/pkgs/development/python-modules/jedi-language-server/default.nix
+++ b/pkgs/development/python-modules/jedi-language-server/default.nix
@@ -2,11 +2,11 @@
 , buildPythonPackage
 , docstring-to-markdown
 , fetchFromGitHub
+, cattrs
 , jedi
 , lsprotocol
 , poetry-core
 , pygls
-, pydantic
 , pyhamcrest
 , pytestCheckHook
 , python-lsp-jsonrpc
@@ -16,8 +16,8 @@
 
 buildPythonPackage rec {
   pname = "jedi-language-server";
-  version = "0.41.0";
-  format = "pyproject";
+  version = "0.41.1";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "pappasam";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-1ujEhoxWcCM1g640aLE60YGiNQLB+G7t7oLVZXW8AMM=";
+    hash = "sha256-+ABxH1iF9FDQ7q6dAQowe3AJSgz+wgCy4JS35WpcnTs=";
   };
 
   pythonRelaxDeps = [
@@ -38,10 +38,10 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    cattrs
     docstring-to-markdown
     jedi
     lsprotocol
-    pydantic
     pygls
   ];
 
