From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] Removing _encode internal function as it was only used by subnet mask which has been removed for now.
Date: Wed, 27 Mar 2024 04:33:21 +0000
Message-ID: <299409.patch.a8ab014e3390@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/a8ab014e3390dfa5e7eb4b07ea13434b886d001a
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/internal.nix | 39 ---------------------------------------
 lib/network/tests.sh     |  7 -------
 2 files changed, 46 deletions(-)

diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index c35140d08928..dd7f6acf6395 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -55,45 +55,6 @@ rec {
   };
 
   ipv4 = {
-    /**
-      Encodes an integer into a valid IPv4 address.
-
-      # Example
-
-      ```nix
-      _encode 0
-      => "0.0.0.0"
-      _encode 3232235521
-      => "192.168.0.1"
-      ```
-
-      # Type
-
-      ```
-      _encode :: Int -> String
-      ```
-
-      # Arguments
-
-      - [num] A decoded integer representation of an IPv4 address.
-
-      # Throws
-
-      - If the argument is less than zero.
-      - If the argument is greater than or equal to 2^32.
-    */
-    _encode =
-      num:
-      if num < 0 then
-        throw "lib.network.ipv4._encode: ${toString num} cannot be encoded into an IPv4 address."
-      # ipv4 only has 4*8 = 32 bits, so 2^32 addresses
-      else if num >= 4294967296 then
-        throw "lib.network.ipv4._encode: ${toString num} is too large to encode into an IPv4 address."
-      else
-        concatStringsSep "." (
-          map (x: toString (mod (num / x) 256)) (reverseList (genList (x: common.pow 2 (x * 8)) 4))
-        );
-
     /**
       Extracts a prefix length from a CIDR and verifies it is valid.
 
diff --git a/lib/network/tests.sh b/lib/network/tests.sh
index 513c9ad97f7c..862d1b5d6250 100755
--- a/lib/network/tests.sh
+++ b/lib/network/tests.sh
@@ -109,13 +109,6 @@ expectEqual 'internal.common.pow 2 0' '1'
 expectEqual 'internal.common.pow 2 3' '8'
 expectFailure 'internal.common.pow 2 (-1)' 'lib.network.pow: Exponent cannot be negative.'
 
-# Test basic cases for encoding IPv4 address.
-expectEqual 'internal.ipv4._encode 0' '"0.0.0.0"'
-expectEqual 'internal.ipv4._encode 4294967295' '"255.255.255.255"'
-expectEqual 'internal.ipv4._encode 3232235521' '"192.168.0.1"'
-expectFailure 'internal.ipv4._encode 4294967296' 'lib.network.ipv4._encode: [[:digit:]]+ is too large to encode into an IPv4 address.'
-expectFailure 'internal.ipv4._encode (-1)' 'lib.network.ipv4._encode: -[[:digit:]]+ cannot be encoded into an IPv4 address.'
-
 # Test basic cases for verifying an address.
 expectEqual 'internal.ipv4._verifyAddress "192.168.0.1/24"' '"192.168.0.1"'
 expectFailure 'internal.ipv4._verifyAddress "192.168.0./24"' 'lib.network.ipv4: CIDR 192.168.0./24 has an empty octet.'
