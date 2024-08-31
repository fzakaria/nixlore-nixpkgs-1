From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.xmlschema: update disabledTests, fix build
Date: Sat, 31 Aug 2024 14:28:43 +0000
Message-ID: <338637.patch.144fdbd9a7d2@nixpkgs.nixlore.dev>
In-Reply-To: <338637@nixpkgs.nixlore.dev>
References: <338637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338637/commits/144fdbd9a7d2fcadb6c6e0f5fbac78e308b52032
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xmlschema/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/xmlschema/default.nix b/pkgs/development/python-modules/xmlschema/default.nix
index 927296f072f7..efb003146714 100644
--- a/pkgs/development/python-modules/xmlschema/default.nix
+++ b/pkgs/development/python-modules/xmlschema/default.nix
@@ -35,10 +35,9 @@ buildPythonPackage rec {
   ];
 
   disabledTests = [
-    # -file://///filer01/MY_HOME/dev/XMLSCHEMA/test.xsd
-    # +file:////filer01/MY_HOME/dev/XMLSCHEMA/test.xsd
-    "test_normalize_url_slashes"
-    "test_normalize_url_with_base_unc_path"
+    # Incorrect error message in pickling test for Python 3.12 in Debian
+    # https://github.com/sissaschool/xmlschema/issues/412
+    "test_pickling_subclassed_schema__issue_263"
   ];
 
   pythonImportsCheck = [ "xmlschema" ];
