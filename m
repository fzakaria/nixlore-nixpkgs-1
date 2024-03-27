From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/28] Added more logic for the ipv4 encode function. Added docs and more tests.
Date: Wed, 27 Mar 2024 04:33:04 +0000
Message-ID: <299409.patch.51de0d0c51bf@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/51de0d0c51bf88235283d0c54bab67f3361851cb
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/internal.nix | 40 +++++++++++++++++++++++++++++++++++++---
 lib/network/tests.sh     | 12 +++++++-----
 2 files changed, 44 insertions(+), 8 deletions(-)

diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index fde4ebf827bb..39344d7e2299 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -11,6 +11,8 @@ let
     reverseList
     toInt
     ;
+
+  inherit (builtins) toString;
 in
 rec {
   common = {
@@ -57,11 +59,43 @@ rec {
       in
       _encode ((foldl (x: y: 2 * x + 1) 0 (range 1 prefixLength')) * (common.pow 2 (32 - prefixLength')));
 
+    /**
+      Encodes an integer into a valid IPv4 address.
+
+      # Example
+
+      ```nix
+      _encode 0
+      => "0.0.0.0"
+      _encode 3232235521
+      => "192.168.0.1"
+      ```
+
+      # Type
+
+      ```
+      _encode :: Int -> String
+      ```
+
+      # Arguments
+
+      - [num] A decoded integer representation of an IPv4 address.
+
+      # Throws
+
+      - If the argument is less than zero.
+      - If the argument is greater than or equal to 2^32.
+    */
     _encode =
       num:
-      concatStringsSep "." (
-        map (x: toString (mod (num / x) 256)) (reverseList (genList (x: common.pow 2 (x * 8)) 4))
-      );
+      if num < 0 then
+        throw "lib.network.ipv4._encode: ${toString num} cannot be encoded into an IPv4 address."
+      else if num > 4294967295 then
+        throw "lib.network.ipv4._encode: ${toString num} is too large to encode into an IPv4 address."
+      else
+        concatStringsSep "." (
+          map (x: toString (mod (num / x) 256)) (reverseList (genList (x: common.pow 2 (x * 8)) 4))
+        );
 
     _verifyPrefixLength =
       splitCidr:
diff --git a/lib/network/tests.sh b/lib/network/tests.sh
index 847f8d7ce3bf..775297b21cb6 100755
--- a/lib/network/tests.sh
+++ b/lib/network/tests.sh
@@ -105,12 +105,14 @@ expectEqual '(ipv4.fromCidr "192.168.0.1/24").address' '"192.168.0.1"'
 expectEqual '(ipv4.fromCidr "192.168.0.1/24").prefixLength' '"24"'
 expectEqual '(ipv4.fromCidr "192.168.0.1/24").subnetMask' '"255.255.255.0"'
 
-# Test basic cases for encoding IPv4 address.
-expectEqual 'internal.ipv4._encode 0' '"0.0.0.0"'
-expectEqual 'internal.ipv4._encode 4294967295' '"255.255.255.255"'
-expectEqual 'internal.ipv4._encode 3232235521' '"192.168.0.1"'
-
 # Test pow function
 expectEqual 'internal.common.pow 2 0' '1'
 expectEqual 'internal.common.pow 2 3' '8'
 expectFailure 'internal.common.pow 2 (-1)' 'lib.network.pow: Exponent cannot be negative.'
+
+# Test basic cases for encoding IPv4 address.
+expectEqual 'internal.ipv4._encode 0' '"0.0.0.0"'
+expectEqual 'internal.ipv4._encode 4294967295' '"255.255.255.255"'
+expectEqual 'internal.ipv4._encode 3232235521' '"192.168.0.1"'
+expectFailure 'internal.ipv4._encode 4294967296' 'lib.network.ipv4._encode: [[:digit:]]+ is too large to encode into an IPv4 address.'
+expectFailure 'internal.ipv4._encode (-1)' 'lib.network.ipv4._encode: -[[:digit:]]+ cannot be encoded into an IPv4 address.'
