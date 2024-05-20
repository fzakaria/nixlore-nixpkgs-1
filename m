From: "FireFly" <firefly@firefly.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.strings: deprecate lib.strings.{head,tail}
Date: Mon, 20 May 2024 14:30:06 +0000
Message-ID: <313144.patch.7c1185b3a423@nixpkgs.nixlore.dev>
In-Reply-To: <313144@nixpkgs.nixlore.dev>
References: <313144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313144/commits/7c1185b3a423f20e0d0e48f36904b07d7ccfce68
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are aliases for builtins.{head,tail}, which only function on lists
and error if you try to feed them strings. They're already exposed under
`lib` and `lib.lists`, which are less misleading names.
---
 lib/strings.nix | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index d281120cad7f..32a2be46ff2d 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -21,7 +21,6 @@ rec {
     filter
     fromJSON
     genList
-    head
     isInt
     isList
     isAttrs
@@ -35,12 +34,22 @@ rec {
     storeDir
     stringLength
     substring
-    tail
     toJSON
     typeOf
     unsafeDiscardStringContext
     ;
 
+  # TODO: warnings added 2025-04-10; remove after NixOS 2025.11
+  head = lib.warn ''
+    lib.strings.head only supports lists; use lib.lists.head instead.
+    The lib.strings.head alias is deprecated and will be removed after the NixOS 2025.11 release.
+  '' lib.head;
+
+  tail = lib.warn ''
+    lib.strings.tail only supports lists; use lib.lists.tail instead.
+    The lib.strings.tail alias is deprecated and will be removed after the NixOS 2025.11 release.
+  '' lib.tail;
+
   /**
     Concatenate a list of strings.
 
@@ -157,7 +166,7 @@ rec {
     if list == [ ] || length list == 1 then
       list
     else
-      tail (
+      lib.tail (
         lib.concatMap (x: [
           separator
           x
@@ -465,7 +474,7 @@ rec {
       # then the regex may not match and `res` will be `null`.
       res = match regex s;
     in
-    optionalString (res != null) (head res);
+    optionalString (res != null) (lib.head res);
 
   /**
     Construct a Unix-style, colon-separated search path consisting of
@@ -1863,7 +1872,7 @@ rec {
     let
       components = splitString "/" url;
       filename = lib.last components;
-      name = head (splitString sep filename);
+      name = lib.head (splitString sep filename);
     in
     assert name != filename;
     name;
@@ -2532,10 +2541,10 @@ rec {
       strippedInput = matchStripInput str;
 
       # RegEx: Match a leading '0' then one or more digits.
-      isLeadingZero = matchLeadingZero (head strippedInput) == [ ];
+      isLeadingZero = matchLeadingZero (lib.head strippedInput) == [ ];
 
       # Attempt to parse input
-      parsedInput = fromJSON (head strippedInput);
+      parsedInput = fromJSON (lib.head strippedInput);
 
       generalError = "toInt: Could not convert ${escapeNixString str} to int.";
 
@@ -2603,10 +2612,10 @@ rec {
       strippedInput = matchStripInput str;
 
       # RegEx: Match at least one '0'.
-      isZero = matchZero (head strippedInput) == [ ];
+      isZero = matchZero (lib.head strippedInput) == [ ];
 
       # Attempt to parse input
-      parsedInput = fromJSON (head strippedInput);
+      parsedInput = fromJSON (lib.head strippedInput);
 
       generalError = "toIntBase10: Could not convert ${escapeNixString str} to int.";
 
