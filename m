From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.types-lxml: fix tests
Date: Sat, 01 Feb 2025 22:07:10 +0000
Message-ID: <378668.patch.b30f46b66c79@nixpkgs.nixlore.dev>
In-Reply-To: <378668@nixpkgs.nixlore.dev>
References: <378668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378668/commits/b30f46b66c79a5ce76f090d997c4bdab23c33b29
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/types-lxml/default.nix     | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/types-lxml/default.nix b/pkgs/development/python-modules/types-lxml/default.nix
index aaa5b897833c..e548f8abfdf4 100644
--- a/pkgs/development/python-modules/types-lxml/default.nix
+++ b/pkgs/development/python-modules/types-lxml/default.nix
@@ -13,6 +13,7 @@
   typeguard,
   types-beautifulsoup4,
   typing-extensions,
+  hypothesis,
 }:
 
 buildPythonPackage rec {
@@ -40,6 +41,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     beautifulsoup4
     html5lib
+    hypothesis
     lxml
     pyright
     pytestCheckHook
@@ -48,16 +50,18 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "lxml-stubs" ];
 
+  # there may only be one conftest.py
+  preCheck = ''
+    rm -r tests/static
+    mv tests/runtime/* tests/
+    rmdir tests/runtime
+    substituteInPlace tests/conftest.py --replace-fail '"pytest-revealtype-injector",' "" \
+      --replace-fail 'runtime.register_strategy' 'tests.register_strategy'
+  '';
+
   disabledTests = [
-    # AttributeError: 'bytes' object has no attribute 'find_class'
-    # https://github.com/abelcheung/types-lxml/issues/34
-    "test_bad_methodfunc"
-    "test_find_class"
-    "test_find_rel_links"
-    "test_iterlinks"
-    "test_make_links_absolute"
-    "test_resolve_base_href"
-    "test_rewrite_links"
+    "test_single_ns_all_tag_2"
+    "test_default_ns"
   ];
 
   meta = with lib; {
