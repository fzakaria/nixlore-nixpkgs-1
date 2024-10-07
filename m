From: "JulianFP" <julian@partanengroup.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.sphinx-mdinclude: fix build
Date: Mon, 07 Oct 2024 03:19:01 +0000
Message-ID: <347002.patch.1070635c99b3@nixpkgs.nixlore.dev>
In-Reply-To: <347002@nixpkgs.nixlore.dev>
References: <347002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347002/commits/1070635c99b31871a60f367186a32ca28d71e09e
X-GitHub-Login: JulianFP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinx-mdinclude/default.nix           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-mdinclude/default.nix b/pkgs/development/python-modules/sphinx-mdinclude/default.nix
index f938f267eb65..397a3270582d 100644
--- a/pkgs/development/python-modules/sphinx-mdinclude/default.nix
+++ b/pkgs/development/python-modules/sphinx-mdinclude/default.nix
@@ -10,6 +10,7 @@
   docutils,
   mistune,
   pygments,
+  sphinx,
 
   # tests
   pytestCheckHook,
@@ -32,12 +33,12 @@ buildPythonPackage rec {
     docutils
     mistune
     pygments
+    sphinx
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
-    broken = true; # https://github.com/omnilib/sphinx-mdinclude/issues/22
     homepage = "https://github.com/omnilib/sphinx-mdinclude";
     changelog = "https://github.com/omnilib/sphinx-mdinclude/blob/v${version}/CHANGELOG.md";
     description = "Sphinx extension for including or writing pages in Markdown format";
@@ -50,6 +51,9 @@ buildPythonPackage rec {
       sphinx-mdinclude is a fork of m2r and m2r2, focused only on providing a Sphinx extension.
     '';
     license = licenses.mit;
-    maintainers = with maintainers; [ flokli ];
+    maintainers = with maintainers; [
+      flokli
+      JulianFP
+    ];
   };
 }
