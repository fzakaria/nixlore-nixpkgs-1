From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] eliot-tree: use `addBinToPathHook`
Date: Mon, 03 Feb 2025 21:22:56 +0000
Message-ID: <379187.patch.df0dc1125db3@nixpkgs.nixlore.dev>
In-Reply-To: <379187@nixpkgs.nixlore.dev>
References: <379187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379187/commits/df0dc1125db3ffa75eefd99c5ff2618bc53b63f8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eliot-tree/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/el/eliot-tree/package.nix b/pkgs/by-name/el/eliot-tree/package.nix
index 3a8c809f933c..637f4af95be0 100644
--- a/pkgs/by-name/el/eliot-tree/package.nix
+++ b/pkgs/by-name/el/eliot-tree/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchPypi,
+  addBinToPathHook,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -32,15 +33,11 @@ python3Packages.buildPythonApplication rec {
   ];
 
   nativeCheckInputs = with python3Packages; [
+    addBinToPathHook
     pytestCheckHook
     testtools
   ];
 
-  # Tests run eliot-tree in out/bin.
-  preCheck = ''
-    export PATH=$out/bin:$PATH
-  '';
-
   pythonImportsCheck = [ "eliottree" ];
 
   meta = {
