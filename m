From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/28] Remove subnet mask from the library for the initial PR.
Date: Wed, 27 Mar 2024 04:33:20 +0000
Message-ID: <299409.patch.b7c93e16e5b6@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/b7c93e16e5b6622d98b4a6d94638f3d02b518751
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/internal.nix | 31 +------------------------------
 lib/network/tests.sh     |  4 ----
 2 files changed, 1 insertion(+), 34 deletions(-)

diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index dcd618872e08..c35140d08928 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -3,7 +3,6 @@ let
   inherit (lib)
     concatStringsSep
     elemAt
-    foldl
     genList
     mod
     range
@@ -55,33 +54,7 @@ rec {
         foldl' (acc: _: acc * base) 1 (range 1 exponent);
   };
 
-  ipv4 = rec {
-    /**
-      Given a prefix length, returns the equivalent subnet mask.
-
-      # Example
-
-      ```nix
-      _prefixToSubnetMask "24"
-      => "255.255.255.0"
-      ```
-
-      # Type
-
-      ```
-      _prefixToSubnetMask :: String -> String
-
-      # Arguments
-
-      - [prefixLength] A prefix length
-    */
-    _prefixToSubnetMask =
-      prefixLength:
-      let
-        prefixLength' = toInt prefixLength;
-      in
-      _encode ((foldl (x: y: 2 * x + 1) 0 (range 1 prefixLength')) * (common.pow 2 (32 - prefixLength')));
-
+  ipv4 = {
     /**
       Encodes an integer into a valid IPv4 address.
 
@@ -198,7 +171,6 @@ rec {
         address = "192.168.0.1";
         cidr = "192.168.0.1/24";
         prefixLength = "24";
-        subnetMask = "255.255.255.0";
       }
       ```
 
@@ -219,7 +191,6 @@ rec {
         prefixLength
       ];
       inherit address prefixLength;
-      subnetMask = _prefixToSubnetMask prefixLength;
     };
   };
 }
diff --git a/lib/network/tests.sh b/lib/network/tests.sh
index 23cedd4297d3..513c9ad97f7c 100755
--- a/lib/network/tests.sh
+++ b/lib/network/tests.sh
@@ -103,7 +103,6 @@ expectFailure() {
 expectEqual '(ipv4.fromCidrString "192.168.0.1/24").cidr' '"192.168.0.1/24"'
 expectEqual '(ipv4.fromCidrString "192.168.0.1/24").address' '"192.168.0.1"'
 expectEqual '(ipv4.fromCidrString "192.168.0.1/24").prefixLength' '"24"'
-expectEqual '(ipv4.fromCidrString "192.168.0.1/24").subnetMask' '"255.255.255.0"'
 
 # Test pow function
 expectEqual 'internal.common.pow 2 0' '1'
@@ -131,6 +130,3 @@ expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/"' 'lib.network.ip
 expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/33"' 'lib.network.ipv4: CIDR 192.168.0.1/33 has an out of bounds prefix length, 33.'
 expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/-1"' 'lib.network.ipv4: CIDR 192.168.0.1/-1 has an out of bounds prefix length, -1.'
 expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/24/bad"' 'lib.network.ipv4: Could not verify prefix length for CIDR 192.168.0.1/24/bad'
-
-# Test prefix length to subnet mask conversion.
-expectEqual 'internal.ipv4._prefixToSubnetMask "24"' '"255.255.255.0"'
