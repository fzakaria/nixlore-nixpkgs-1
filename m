From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.great-tables: add python312Packages.shiny for tests
Date: Sun, 15 Sep 2024 09:01:35 +0000
Message-ID: <342017.patch.e91370caa57e@nixpkgs.nixlore.dev>
In-Reply-To: <342017@nixpkgs.nixlore.dev>
References: <342017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342017/commits/e91370caa57e0d1a7d6c544f020341d1de794c36
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/great-tables/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/great-tables/default.nix b/pkgs/development/python-modules/great-tables/default.nix
index 6283a429f8b3..14f242ed0683 100644
--- a/pkgs/development/python-modules/great-tables/default.nix
+++ b/pkgs/development/python-modules/great-tables/default.nix
@@ -25,6 +25,7 @@
   pytestCheckHook,
   pytest-cov-stub,
   requests,
+  shiny,
   syrupy,
 }:
 
@@ -66,13 +67,10 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-cov-stub
     requests
+    shiny
     syrupy
   ];
 
-  disabledTestPaths = [
-    "tests/test_shiny.py" # requires `shiny` python package, not in Nixpkgs
-  ];
-
   disabledTests = [
     # require selenium with chrome driver:
     "test_save_image_file"
