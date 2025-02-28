From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.ailment: 9.2.141 -> 9.2.144
Date: Fri, 28 Feb 2025 18:31:49 +0000
Message-ID: <385864.patch.7c5d5f478500@nixpkgs.nixlore.dev>
In-Reply-To: <385864@nixpkgs.nixlore.dev>
References: <385864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385864/commits/7c5d5f47850027f0a18ac2e327157ad350cffa65
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ailment/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ailment/default.nix b/pkgs/development/python-modules/ailment/default.nix
index 855cd8902a6d..bac75bd75a51 100644
--- a/pkgs/development/python-modules/ailment/default.nix
+++ b/pkgs/development/python-modules/ailment/default.nix
@@ -6,11 +6,12 @@
   pyvex,
   setuptools,
   typing-extensions,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "ailment";
-  version = "9.2.141";
+  version = "9.2.144";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -19,7 +20,7 @@ buildPythonPackage rec {
     owner = "angr";
     repo = "ailment";
     tag = "v${version}";
-    hash = "sha256-TNwqf5MMqIaugOEiB0CQKAPI7AvjKTp9zJocc4GUvpg=";
+    hash = "sha256-ZA/XSKp6Xn1mciVMJ/FVHdz0Orstx1ib2feBtIfGLa0=";
   };
 
   build-system = [ setuptools ];
@@ -34,6 +35,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "ailment" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Angr Intermediate Language";
     homepage = "https://github.com/angr/ailment";
