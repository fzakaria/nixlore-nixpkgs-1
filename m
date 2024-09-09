From: "Alice Carroll" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.generators.toINI: allow lists of name-value pairs as section contents
Date: Mon, 09 Sep 2024 09:43:12 +0000
Message-ID: <340726.patch.5174f1b421b1@nixpkgs.nixlore.dev>
In-Reply-To: <340726@nixpkgs.nixlore.dev>
References: <340726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340726/commits/5174f1b421b12632d5f9620356ffd6ff9b442a45
X-GitHub-Login: magistau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some sofware depends on the order of elements inside a section.
For example, [aerc] needs the `filters` section
to be ordered from the most to least specific ([`aerc-config(5)`][aerc-config-filters]).

[aerc]: https://aerc-mail.org
[aerc-config-filters]: https://git.sr.ht/~rjarry/aerc/tree/master/item/doc/aerc-config.5.scd#L954
---
 lib/generators.nix |  8 +++++---
 lib/tests/misc.nix | 34 ++++++++++++++++++++++++++++++++++
 2 files changed, 39 insertions(+), 3 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index d20abb6264ab..3c288873942e 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -26,6 +26,7 @@ let
     any
     attrNames
     attrValues
+    attrsToList
     concatLists
     concatMap
     concatMapStringsSep
@@ -195,11 +196,12 @@ rec {
       mkLine = k: v: indent + mkKeyValue k v + "\n";
       mkLines =
         if listsAsDuplicateKeys then
-          k: v: map (mkLine k) (if isList v then v else [ v ])
+          { name, value }: map (mkLine name) (if isList value then value else [ value ])
         else
-          k: v: [ (mkLine k v) ];
+          { name, value }: [ (mkLine name value) ];
     in
-    attrs: concatStrings (concatLists (mapAttrsToList mkLines attrs));
+    attrs:
+    concatStrings (concatLists (map mkLines (if isAttrs attrs then attrsToList attrs else attrs)));
 
   /**
     Generate an INI-style config file from an
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e118461a3d35..744e6dea7b86 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2703,6 +2703,40 @@ runTests {
     '';
   };
 
+  testToINIOrdered = {
+    expr = generators.toINI { } {
+      bar = [
+        {
+          name = "foo";
+          value = 1;
+        }
+        {
+          name = "qux";
+          value = 2;
+        }
+      ];
+      baz = [
+        {
+          name = "qux";
+          value = 2;
+        }
+        {
+          name = "foo";
+          value = 1;
+        }
+      ];
+    };
+    expected = ''
+      [bar]
+      foo=1
+      qux=2
+
+      [baz]
+      qux=2
+      foo=1
+    '';
+  };
+
   testToINIWithGlobalSectionEmpty = {
     expr = generators.toINIWithGlobalSection { } {
       globalSection = {
