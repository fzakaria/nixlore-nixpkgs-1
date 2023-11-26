From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/attrsets: Add imap0Attrs and imap0Attrs'
Date: Sun, 26 Nov 2023 05:26:52 +0000
Message-ID: <270049.patch.6d87d0454381@nixpkgs.nixlore.dev>
In-Reply-To: <270049@nixpkgs.nixlore.dev>
References: <270049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270049/commits/6d87d04543816897ebf63072d670b2d90531b723
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
Co-authored-by: Silvan Mosberger <silvan.mosberger@moduscreate.com>
---
 lib/attrsets.nix   | 80 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 37 +++++++++++++++++++++
 2 files changed, 117 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index d47e72bb2910..89eac87d33a3 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -28,6 +28,7 @@ let
     groupBy
     take
     foldl
+    imap0
     ;
 in
 
@@ -1054,6 +1055,85 @@ rec {
   */
   mapAttrs' = f: set: listToAttrs (mapAttrsToList f set);
 
+  /*
+    Map the values of an attribute set to the result of
+    calling a function on each attribute.
+
+    The function takes three positional arguments:
+    1. (Int): The attribute's alphabetical index (starting at 0).
+    2. (String): The attribute's name
+    3. (Any): The attribute's value.
+
+    This function is similar to [`builtins.mapAttrs`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-mapAttrs)
+    but additionally passes the index to the function.
+
+    # Inputs
+
+    `f`
+
+    : A function to use when mapping over the attributes
+
+    `set`
+
+    : The set to map over
+
+    # Type
+      imap0Attrs :: (Int -> String -> a -> b) -> { ... :: a } -> { ... :: b }
+
+    # Examples
+    :::{.example}
+    ## Simple example
+    ```nix
+      imap0Attrs (i: name: value: value + i)
+         { a = 1; b = 1; c = 1; }
+      => { a = 1; b = 2; c = 3; }
+    ```
+
+    :::
+  */
+  imap0Attrs =
+    f: set: listToAttrs (imap0 (i: attr: nameValuePair attr (f i attr set.${attr})) (attrNames set));
+
+  /*
+    Map the names and values of an attribute set to a new set using a function.
+
+    The function takes three positional arguments
+
+    1. (Int): The attribute's alphabetical index
+    2. (String): The attribute's name
+    3. (Any): The attribute's value
+
+    and should output a name value pair like `{ name = "a-new-name", value = "any value"}`.
+    You can use a function like `NameValuePair`.
+
+    This function is similar to `lib.mapAttrs'` but addtionally passes the index to the function.
+
+    # Inputs
+
+    `f`
+
+    : A function taking three arguments and returning a name value pair `{name :: String; value:: Any}`
+
+    `set`
+
+    : The set to map over
+
+    # Type
+       imap0Attrs' :: (Int -> String -> { ... :: a } -> {name :: String; value:: b}) -> { ... :: a } -> { ... :: b}
+
+    # Example
+    :::{.example}
+    ## Simple example
+
+    ```
+      imap0Attrs' (i: name: value: nameValuePair "${name}${toString i}" (value + i))
+         { a = 2; b = 3; }
+      => { a0 = 2; b1 = 4 }
+    ```
+    :::
+  */
+  imap0Attrs' = f: set: listToAttrs (imap0 (i: attr: f i attr set.${attr}) (attrNames set));
+
   /**
     Call a function for each attribute in the given set and return
     the result in a list.
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index bb5603de75bd..593e74c1eedc 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1639,6 +1639,43 @@ runTests {
     };
   };
 
+  testImap0Attrs = {
+    expr =
+      attrsets.imap0Attrs
+        (
+          i: name: value:
+          value + i
+        )
+        {
+          a = 1;
+          b = 2;
+          c = 3;
+        };
+    expected = {
+      a = 1;
+      b = 3;
+      c = 5;
+    };
+  };
+  testImapAttrsPrime = {
+    expr =
+      attrsets.imap0Attrs'
+        (
+          i: name: value:
+          nameValuePair "${name}${toString i}" (value + i)
+        )
+        {
+          a = 1;
+          b = 2;
+          c = 3;
+        };
+    expected = {
+      a0 = 1;
+      b1 = 3;
+      c2 = 5;
+    };
+  };
+
   testListCommonPrefixExample1 = {
     expr = lists.commonPrefix [ 1 2 3 4 5 6 ] [ 1 2 4 8 ];
     expected = [
