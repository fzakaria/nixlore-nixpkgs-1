From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/28] Document and test the pow function.
Date: Wed, 27 Mar 2024 04:33:03 +0000
Message-ID: <299409.patch.5a963ec2c8b1@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/5a963ec2c8b1d9d018c866b3f3f92e18a287d28f
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/internal.nix | 51 ++++++++++++++++++++++++++++++----------
 lib/network/tests.sh     | 23 ++++++++++++++++++
 2 files changed, 62 insertions(+), 12 deletions(-)

diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index 3631fbe1f04b..fde4ebf827bb 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -11,29 +11,56 @@ let
     reverseList
     toInt
     ;
-
-  pow =
-    base: exponent:
-    if exponent < 0 then
-      throw "lib.network.pow: Exponent cannot be negative."
-    else if exponent == 0 then
-      1
-    else
-      fold (x: y: y * base) base (range 2 exponent);
 in
-{
+rec {
+  common = {
+    /**
+      Given a base and exponent, calculates base raised to the exponent.
+
+      # Example
+
+      ```nix
+      pow 2 3
+      => 8
+      ```
+
+      # Type
+
+      ```
+      pow :: Int -> Int -> Int
+      ```
+
+      # Arguments
+
+      - [base] The base.
+      - [exponent] The exponent.
+
+      # Throws
+
+      - If the exponent is less than 0.
+    */
+    pow =
+      base: exponent:
+      if exponent < 0 then
+        throw "lib.network.pow: Exponent cannot be negative."
+      else if exponent == 0 then
+        1
+      else
+        fold (x: y: y * base) base (range 2 exponent);
+  };
+
   ipv4 = rec {
     _prefixToSubnetMask =
       prefixLength:
       let
         prefixLength' = toInt prefixLength;
       in
-      _encode ((foldl (x: y: 2 * x + 1) 0 (range 1 prefixLength')) * (pow 2 (32 - prefixLength')));
+      _encode ((foldl (x: y: 2 * x + 1) 0 (range 1 prefixLength')) * (common.pow 2 (32 - prefixLength')));
 
     _encode =
       num:
       concatStringsSep "." (
-        map (x: toString (mod (num / x) 256)) (reverseList (genList (x: pow 2 (x * 8)) 4))
+        map (x: toString (mod (num / x) 256)) (reverseList (genList (x: common.pow 2 (x * 8)) 4))
       );
 
     _verifyPrefixLength =
diff --git a/lib/network/tests.sh b/lib/network/tests.sh
index e39fd80567bf..847f8d7ce3bf 100755
--- a/lib/network/tests.sh
+++ b/lib/network/tests.sh
@@ -81,6 +81,24 @@ expectEqual() {
 }
 
 
+# Check that a nix expression fails to evaluate (strictly, read-write-mode).
+# And check the received stderr against a regex
+# The expression has `lib.network` in scope.
+# Usage: expectFailure NIX REGEX
+expectFailure() {
+    local expr=$1
+    local expectedErrorRegex=$2
+    if result=$(nix-instantiate --eval --strict --read-write-mode --show-trace 2>"$tmp/stderr" \
+        --expr "$prefixExpression $expr"); then
+        die "$expr evaluated successfully to $result, but it was expected to fail"
+    fi
+    stderr=$(<"$tmp/stderr")
+    if [[ ! "$stderr" =~ $expectedErrorRegex ]]; then
+        die "$expr should have errored with this regex pattern:\n\n$expectedErrorRegex\n\nbut this was the actual error:\n\n$stderr"
+    fi
+}
+
+
 # Test basic cases for ingesting a CIDR string.
 expectEqual '(ipv4.fromCidr "192.168.0.1/24").cidr' '"192.168.0.1/24"'
 expectEqual '(ipv4.fromCidr "192.168.0.1/24").address' '"192.168.0.1"'
@@ -91,3 +109,8 @@ expectEqual '(ipv4.fromCidr "192.168.0.1/24").subnetMask' '"255.255.255.0"'
 expectEqual 'internal.ipv4._encode 0' '"0.0.0.0"'
 expectEqual 'internal.ipv4._encode 4294967295' '"255.255.255.255"'
 expectEqual 'internal.ipv4._encode 3232235521' '"192.168.0.1"'
+
+# Test pow function
+expectEqual 'internal.common.pow 2 0' '1'
+expectEqual 'internal.common.pow 2 3' '8'
+expectFailure 'internal.common.pow 2 (-1)' 'lib.network.pow: Exponent cannot be negative.'
