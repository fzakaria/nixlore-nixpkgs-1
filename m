From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] polish docs some more
Date: Wed, 27 Nov 2024 20:55:51 +0000
Message-ID: <359668.patch.adaa94a60741@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/adaa94a60741a6647ed663247ad9027b93f50f8e
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 146 ++++++++++++++++++++++++-----------------------
 1 file changed, 76 insertions(+), 70 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 1bc9fc292209..46ab86c3d8a4 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -519,12 +519,6 @@ rec {
       containing the rest of the attrpath declaration or a string which
       terminates the attrpath declaration.
 
-    # Type
-
-    ```
-    TODO
-    ```
-
     # Examples
     :::{.example}
     ## `lib.attrsets.associateWithAttrPath'` usage example
@@ -548,74 +542,86 @@ rec {
     else
       combine (associateWithAttrPath' pack combine currentPath) remaining;
 
-  # This function associates arbitrary strings with attribute paths in the form
-  # of a list of name-value pairs consumable by `builtins.listToAttrs`.
-  #
-  # To declare the attribute paths, you simply declare an attrset with
-  # (optionally) nested attributes that describe the paths and set the final
-  # attributes equal to the strings which you want to associate the paths with.
-  #
-  # This also works with paths that require quoting; simply quote your
-  # specification's attributes as usual.
-  #
-  # {
-  #   foo.bar = "somestring";
-  #   foo.baz = "otherstring";
-  #   any.path."can.be".expressed.here = "otherstring";
-  # }
-  #
-  # results in:
-  #
-  # [
-  #   {
-  #     name = "somestring";
-  #     value = [ "foo" "bar" ];
-  #   }
-  #   {
-  #     name = "otherstring";
-  #     value = [ "foo" "baz" ];
-  #   }
-  #   {
-  #     name = "otherstring";
-  #     value = [ "any" "path" "can.be" "expressed" "here" ];
-  #   }
-  # ]
-  # TODO document arguments
-  #
-  # Each strings can be associated with multiple attribute paths.
-  #
-  # In most cases, you'd typically use the singular variant of this function.
+  /**
+    This function associates arbitrary strings with attribute paths in the form
+    of a list of name-value pairs consumable by `builtins.listToAttrs`.
+
+    To declare the attribute paths, you simply declare an attrset with
+    (optionally) nested attributes that describe the paths and set the final
+    attributes equal to the strings which you want to associate the paths with.
+
+    This also works with paths that require quoting; simply quote your
+    specification's attributes as usual.
+
+    Each string can be associated with multiple attribute paths, resulting in
+    multiple list elements with the same name.
+
+    In most cases, you'd typically use the singular variant of this function.
+
+    # Examples
+    :::{.example}
+    ## `lib.attrsets.associateWithAttrPathMultiple` usage example
+
+    ```Nix
+    lib.attrsets.associateWithAttrPathMultiple {
+      foo.bar = "somestring";
+      foo.baz = "otherstring";
+      any.path."can.be".expressed.here = "otherstring";
+    }
+    =>
+    [
+      {
+        name = "somestring";
+        value = [ "foo" "bar" ];
+      }
+      {
+        name = "otherstring";
+        value = [ "foo" "baz" ];
+      }
+      {
+        name = "otherstring";
+        value = [ "any" "path" "can.be" "expressed" "here" ];
+      }
+    ]
+    ```
+    :::
+  */
   associateWithAttrPathMultiple = associateWithAttrPath' (name: path: [ (nameValuePair name path) ]) (
     recursor: remaining: concatMap (next: recursor next remaining.${next}) (attrNames remaining)
   );
 
-  # This function associates arbitrary strings with attribute paths in the form
-  # of an attrset.
-  #
-  # To declare the attribute paths, you simply declare an attrset with
-  # (optionally) nested attributes that describe the paths and set the final
-  # attributes equal to the strings which you want to associate the paths with.
-  #
-  # This also works with paths that require quoting; simply quote your
-  # specification's attributes as usual.
-  #
-  # Example:
-  #
-  # {
-  #   foo.bar = "from";
-  #   foo."bar.baz" = "to";
-  # }
-  #
-  # Results in:
-  #
-  # {
-  #   from = [ "foo" "bar" ];
-  #   to = [ "foo" "bar.baz" ];
-  # }
-  #
-  # The same string MUST NOT be associated with multiple attribute paths. This
-  # results in undefined behaviour. Use associateWithAttrPath' instead if you
-  # need to handle multiple instances of the same string.
+  /**
+    This function associates arbitrary strings with attribute paths in the form
+    of an attrset.
+
+    To declare the attribute paths, you simply declare an attrset with
+    (optionally nested) attributes that describe the paths and set the final
+    attributes equal to the strings which you want to associate the paths with.
+
+    This also works with paths that require quoting; simply quote your
+    specification's attributes as usual.
+
+    # Examples
+    :::{.example}
+    ## `lib.attrsets.associateWithAttrPath` usage example
+
+    ```Nix
+    lib.attrsets.associateWithAttrPath {
+      foo.bar = "from";
+      foo."bar.baz" = "to";
+    }
+    =>
+    {
+      from = [ "foo" "bar" ];
+      to = [ "foo" "bar.baz" ];
+    }
+    ```
+    :::
+
+    The same string MUST NOT be associated with multiple attribute paths. This
+    results in undefined behaviour. Use associateWithAttrPath' instead if you
+    need to handle multiple instances of the same string.
+  */
   associateWithAttrPath = associateWithAttrPath' (name: path: { ${name} = path; }) (
     recursor: remaining: concatMapAttrs recursor remaining
   ) [ ] null;
