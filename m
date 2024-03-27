From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] Updated network library using official nixfmt.
Date: Wed, 27 Mar 2024 04:32:59 +0000
Message-ID: <299409.patch.79dc1bc8e022@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/79dc1bc8e022a7f667477b6f537647efdcc9100a
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/default.nix  | 20 ++++++-----
 lib/network/internal.nix | 73 ++++++++++++++++++++--------------------
 2 files changed, 48 insertions(+), 45 deletions(-)

diff --git a/lib/network/default.nix b/lib/network/default.nix
index 4b9d9d127980..6c702a59998b 100644
--- a/lib/network/default.nix
+++ b/lib/network/default.nix
@@ -1,12 +1,16 @@
-{lib}: let
-  internal = import ./internal.nix {inherit lib;};
-in {
+{ lib }:
+let
+  internal = import ./internal.nix { inherit lib; };
+in
+{
   ipv4 = {
-    fromCidr = cidr: let
-      splitCidr = lib.splitString "/" cidr;
-      address = lib.elemAt splitCidr 0;
-      prefixLength = internal.ipv4._verifyPrefixLength splitCidr;
-    in
+    fromCidr =
+      cidr:
+      let
+        splitCidr = lib.splitString "/" cidr;
+        address = lib.elemAt splitCidr 0;
+        prefixLength = internal.ipv4._verifyPrefixLength splitCidr;
+      in
       internal.ipv4._makeIPv4 address prefixLength;
   };
 }
diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index 1289de2b3813..d6848d85b4b2 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -1,49 +1,48 @@
-{lib}: {
+{ lib }:
+{
   ipv4 = rec {
-    _prefixToSubnetMask = prefix: let
-      prefix' = lib.toInt prefix;
-      numOctets = 4;
-      octetBits = 8;
-      octetMin = 0;
-      octetMax = 255;
-      # How many initial parts of the mask are full (=255)
-      fullParts = prefix' / octetBits;
-    in
-      lib.concatMapStringsSep
-      "."
-      builtins.toString
-      (
+    _prefixToSubnetMask =
+      prefix:
+      let
+        prefix' = lib.toInt prefix;
+        numOctets = 4;
+        octetBits = 8;
+        octetMin = 0;
+        octetMax = 255;
+        # How many initial parts of the mask are full (=255)
+        fullParts = prefix' / octetBits;
+      in
+      lib.concatMapStringsSep "." builtins.toString (
         lib.genList (
           idx:
           # Fill up initial full parts
-            if idx < fullParts
-            then octetMax
-            # If we're above the first non-full part, fill with 0
-            else if fullParts < idx
-            then octetMin
-            # First non-full part generation
-            else _genPartialMask (lib.mod prefix' octetBits)
-        )
-        numOctets
+          if idx < fullParts then
+            octetMax
+          # If we're above the first non-full part, fill with 0
+          else if fullParts < idx then
+            octetMin
+          # First non-full part generation
+          else
+            _genPartialMask (lib.mod prefix' octetBits)
+        ) numOctets
       );
 
-    _genPartialMask = n:
-      if n == 0
-      then 0
-      else _genPartialMask (n - 1) / 2 + 128;
+    _genPartialMask = n: if n == 0 then 0 else _genPartialMask (n - 1) / 2 + 128;
 
-    _verifyPrefixLength = splitCidr:
-      if (builtins.length splitCidr) == 1
-      then "32"
-      else if (builtins.length splitCidr) == 2
-      then
-        if lib.elemAt splitCidr 1 == ""
-        then throw "no empty prefix"
-        else lib.elemAt splitCidr 1
-      else throw "bad stuff happened";
+    _verifyPrefixLength =
+      splitCidr:
+      if (builtins.length splitCidr) == 1 then
+        "32"
+      else if (builtins.length splitCidr) == 2 then
+        if lib.elemAt splitCidr 1 == "" then throw "no empty prefix" else lib.elemAt splitCidr 1
+      else
+        throw "bad stuff happened";
 
     _makeIPv4 = address: prefixLength: {
-      cidr = lib.concatStringsSep "/" [address prefixLength];
+      cidr = lib.concatStringsSep "/" [
+        address
+        prefixLength
+      ];
       inherit address prefixLength;
       subnetMask = _prefixToSubnetMask prefixLength;
     };
