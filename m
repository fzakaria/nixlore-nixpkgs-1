From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] Avoid top-level `with ...;` in pkgs/development/tools/vim-vint/default.nix
Date: Mon, 25 Mar 2024 21:35:00 +0000
Message-ID: <299022.patch.d8d613b29e05@nixpkgs.nixlore.dev>
In-Reply-To: <299022@nixpkgs.nixlore.dev>
References: <299022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299022/commits/d8d613b29e0588598577ad2fe2d0eb63b489e41f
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
