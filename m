From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/67] Avoid top-level `with ...;` in pkgs/development/tools/vim-vint/default.nix
Date: Tue, 19 Mar 2024 23:08:18 +0000
Message-ID: <297289.patch.7269eec38f91@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/7269eec38f914eae7c13029daffb49c97ffa6791
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/vim-vint/default.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/vim-vint/default.nix b/pkgs/development/tools/vim-vint/default.nix
index d5f37bdb2bbc..77a699c5b99d 100644
--- a/pkgs/development/tools/vim-vint/default.nix
+++ b/pkgs/development/tools/vim-vint/default.nix
@@ -1,6 +1,20 @@
 { lib, python3Packages, fetchPypi }:
 
-with python3Packages;
+let
+  inherit (lib) licenses maintainers platforms;
+
+  inherit (python3Packages)
+    ansicolor
+    buildPythonApplication
+    chardet
+    mock
+    pytest
+    pytest-cov
+    pythonAtLeast
+    pyyaml
+    setuptools
+    ;
+in
 
 buildPythonApplication rec {
   pname = "vim-vint";
@@ -23,7 +37,7 @@ buildPythonApplication rec {
     sed -i 's/mock == 1.0.1/mock/g' setup.py
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Fast and Highly Extensible Vim script Language Lint implemented by Python";
     homepage = "https://github.com/Kuniwak/vint";
     license = licenses.mit;
