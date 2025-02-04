From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.depyf: enable tests
Date: Tue, 04 Feb 2025 20:48:13 +0000
Message-ID: <379415.patch.d13410f25e0d@nixpkgs.nixlore.dev>
In-Reply-To: <379415@nixpkgs.nixlore.dev>
References: <379415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379415/commits/d13410f25e0d28bc4163f5ea2f9ceafa373ffb74
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/depyf/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/depyf/default.nix b/pkgs/development/python-modules/depyf/default.nix
index 3792e9997a28..a47cc7fd78a9 100644
--- a/pkgs/development/python-modules/depyf/default.nix
+++ b/pkgs/development/python-modules/depyf/default.nix
@@ -5,6 +5,7 @@
   astor,
   dill,
   filelock,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -28,7 +29,9 @@ buildPythonPackage rec {
     filelock
   ];
 
-  pythonImportCheck = [ "depyf" ];
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "depyf" ];
 
   meta = with lib; {
     description = "Decompile python functions, from bytecode to source code";
