From: "itslychee" <itslychee@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.import-expression: mark >=3.12 python versions as broken
Date: Tue, 28 May 2024 03:16:44 +0000
Message-ID: <315235.patch.203f1ead6a20@nixpkgs.nixlore.dev>
In-Reply-To: <315235@nixpkgs.nixlore.dev>
References: <315235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315235/commits/203f1ead6a20040ffca4d379fc2c3f3f68f8bdec
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: @tomberek
---
 pkgs/development/python-modules/import-expression/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/import-expression/default.nix b/pkgs/development/python-modules/import-expression/default.nix
index 3407aa277152..73c8ed123f04 100644
--- a/pkgs/development/python-modules/import-expression/default.nix
+++ b/pkgs/development/python-modules/import-expression/default.nix
@@ -2,8 +2,8 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch,
   pytestCheckHook,
+  pythonAtLeast,
   astunparse,
   setuptools,
 }:
@@ -35,6 +35,7 @@ buildPythonPackage rec {
       mit
       psfl
     ];
+    broken = pythonAtLeast "3.12";
     mainProgram = "import-expression";
     maintainers = with lib.maintainers; [ lychee ];
   };
