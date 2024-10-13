From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] lib.generators: add customPrinters support to toPretty
Date: Sun, 13 Oct 2024 11:05:18 +0000
Message-ID: <348238.patch.e4647d04a88e@nixpkgs.nixlore.dev>
In-Reply-To: <348238@nixpkgs.nixlore.dev>
References: <348238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348238/commits/e4647d04a88e94f4468917bf1d7e99ee8a7eaae7
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 31 ++++++++++++++++++++++++++++++-
 lib/tests/misc.nix | 44 ++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 74 insertions(+), 1 deletion(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 9f9fb834ca07..54966fa72542 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -516,6 +516,28 @@ rec {
       : If this option is true, the output is indented with newlines for attribute sets and lists
     : indent
       : Initial indentation level
+    : customPrinters
+      : A set of custom pretty printers. Using these you can add pretty printers
+        for your own custom abstract data types or override existing
+        pretty-prints.
+
+        ```
+        {
+          myCustomThing = {
+            # A function that determines whether the current value should be printed using this printer
+            check = _: false;
+            # A function that returns the current value as a pretty string
+            print =
+              {
+                v, # The current value
+                indent, # The current indent
+                go, # The recursive function taking indent and value as parameters
+                ...
+              }:
+              "";
+          };
+        }
+        ```
 
     Value
     : The value to be pretty printed
@@ -525,6 +547,7 @@ rec {
       allowPrettyValues ? false,
       multiline ? true,
       indent ? "",
+      customPrinters ? { },
     }:
     let
       go =
@@ -532,8 +555,14 @@ rec {
         let
           introSpace = if multiline then "\n${indent}  " else " ";
           outroSpace = if multiline then "\n${indent}" else " ";
+          customMatches = lib.pipe customPrinters [
+            lib.attrValues
+            (lib.filter (it: it.check v))
+          ];
         in
-        if isInt v then
+        if lib.length customMatches >= 1 then
+          (lib.head customMatches).print { inherit indent v go; }
+        else if isInt v then
           toString v
         # toString loses precision on floats, so we use toJSON instead. This isn't perfect
         # as the resulting string may not parse back as a float (e.g. 42, 1e-06), but for
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 437714a2822e..b47c1babba59 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2727,6 +2727,50 @@ runTests {
     };
     expected = "«foo»";
   };
+  testToPrettyCustomPrinters = {
+    expr =
+      generators.toPretty
+        {
+          customPrinters.special = {
+            check = v: lib.isAttrs v && v.type or null == "special" && v ? special;
+            print = { v, ... }: "<<special: ${v.special}>>";
+          };
+        }
+        {
+          foo = [
+            {
+              bar = {
+                type = "special";
+                special = "with value";
+              };
+            }
+            {
+              type = "not special";
+              special = "but still with value";
+            }
+            {
+              type = "special";
+              no = "value";
+            }
+          ];
+        };
+    expected = ''
+      {
+        foo = [
+          {
+            bar = <<special: with value>>;
+          }
+          {
+            special = "but still with value";
+            type = "not special";
+          }
+          {
+            no = "value";
+            type = "special";
+          }
+        ];
+      }'';
+  };
 
   testToPlistUnescaped = {
     expr = mapAttrs (const (generators.toPlist { })) {
