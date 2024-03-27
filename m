From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/28] Swapped the subnet mask function. Added tests for the new encode function.
Date: Wed, 27 Mar 2024 04:33:01 +0000
Message-ID: <299409.patch.5730535f52f7@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/5730535f52f72cd65264fc5b7a8582b9cb5c6c9a
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/internal.nix | 62 +++++++++++++++++++++++-----------------
 1 file changed, 36 insertions(+), 26 deletions(-)

diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index d6848d85b4b2..3631fbe1f04b 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -1,45 +1,55 @@
 { lib }:
+let
+  inherit (lib)
+    concatStringsSep
+    elemAt
+    fold
+    foldl
+    genList
+    mod
+    range
+    reverseList
+    toInt
+    ;
+
+  pow =
+    base: exponent:
+    if exponent < 0 then
+      throw "lib.network.pow: Exponent cannot be negative."
+    else if exponent == 0 then
+      1
+    else
+      fold (x: y: y * base) base (range 2 exponent);
+in
 {
   ipv4 = rec {
     _prefixToSubnetMask =
-      prefix:
+      prefixLength:
       let
-        prefix' = lib.toInt prefix;
-        numOctets = 4;
-        octetBits = 8;
-        octetMin = 0;
-        octetMax = 255;
-        # How many initial parts of the mask are full (=255)
-        fullParts = prefix' / octetBits;
+        prefixLength' = toInt prefixLength;
       in
-      lib.concatMapStringsSep "." builtins.toString (
-        lib.genList (
-          idx:
-          # Fill up initial full parts
-          if idx < fullParts then
-            octetMax
-          # If we're above the first non-full part, fill with 0
-          else if fullParts < idx then
-            octetMin
-          # First non-full part generation
-          else
-            _genPartialMask (lib.mod prefix' octetBits)
-        ) numOctets
-      );
+      _encode ((foldl (x: y: 2 * x + 1) 0 (range 1 prefixLength')) * (pow 2 (32 - prefixLength')));
 
-    _genPartialMask = n: if n == 0 then 0 else _genPartialMask (n - 1) / 2 + 128;
+    _encode =
+      num:
+      concatStringsSep "." (
+        map (x: toString (mod (num / x) 256)) (reverseList (genList (x: pow 2 (x * 8)) 4))
+      );
 
     _verifyPrefixLength =
       splitCidr:
       if (builtins.length splitCidr) == 1 then
         "32"
       else if (builtins.length splitCidr) == 2 then
-        if lib.elemAt splitCidr 1 == "" then throw "no empty prefix" else lib.elemAt splitCidr 1
+        if elemAt splitCidr 1 == "" then
+          throw "lib.network: Got a CIDR with no prefix length."
+        else
+          elemAt splitCidr 1
       else
-        throw "bad stuff happened";
+        throw "lib.network: Could not verify prefix length.";
 
     _makeIPv4 = address: prefixLength: {
-      cidr = lib.concatStringsSep "/" [
+      cidr = concatStringsSep "/" [
         address
         prefixLength
       ];
