From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] Added a function to verify ipv4 addresses and more tests.
Date: Wed, 27 Mar 2024 04:33:15 +0000
Message-ID: <299409.patch.61163266dcef@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/61163266dcef413c68ef6b569e3951e29771aa28
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/default.nix  |  3 +--
 lib/network/internal.nix | 25 +++++++++++++++++++++----
 lib/network/tests.sh     | 15 +++++++++++----
 3 files changed, 33 insertions(+), 10 deletions(-)

diff --git a/lib/network/default.nix b/lib/network/default.nix
index 7824e69f89b7..a5f9c4457b1a 100644
--- a/lib/network/default.nix
+++ b/lib/network/default.nix
@@ -7,8 +7,7 @@ in
     fromCidrString =
       cidr:
       let
-        splitCidr = lib.splitString "/" cidr;
-        address = lib.elemAt splitCidr 0;
+        address = internal.ipv4._verifyAddress cidr;
         prefixLength = internal.ipv4._verifyPrefixLength cidr;
       in
       internal.ipv4._parse address prefixLength;
diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index 68eea011570b..16aa4c776502 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -12,7 +12,7 @@ let
     toInt
     ;
 
-  inherit (builtins) toString;
+  inherit (builtins) all any toString;
 in
 rec {
   common = {
@@ -153,18 +153,35 @@ rec {
       if (builtins.length splitCidr) == 1 then
         "32"
       else if (builtins.length splitCidr) > 2 then
-        throw "lib.network.ipv4: Could not verify prefix length."
+        throw "lib.network.ipv4: Could not verify prefix length for CIDR ${cidr}."
       else
         let
           afterSlash = elemAt splitCidr 1;
         in
         if afterSlash == "" then
-          throw "lib.network.ipv4: Got a CIDR with no prefix length."
+          throw "lib.network.ipv4: CIDR ${cidr} has no prefix length."
         else if toInt afterSlash > 32 || toInt afterSlash < 0 then
-          throw "lib.network.ipv4: Got a CIDR with out of bounds prefix length, ${afterSlash}."
+          throw "lib.network.ipv4: CIDR ${cidr} has an out of bounds prefix length, ${afterSlash}."
         else
           afterSlash;
 
+    _verifyAddress =
+      cidr:
+      let
+        splitCidr = lib.splitString "/" cidr;
+        address = elemAt splitCidr 0;
+        splitAddress = lib.splitString "." address;
+        intOctets = map toInt splitAddress;
+      in
+      if (builtins.length splitAddress) != 4 then
+        throw "lib.network.ipv4: CIDR ${cidr} is not of the correct form."
+      else if any (x: x == "") splitAddress then
+        throw "lib.network.ipv4: CIDR ${cidr} has an empty octet."
+      else if !(all (x: x >= 0 && x <= 255)) intOctets then
+        throw "lib.network.ipv4: CIDR ${cidr} has an out of bounds octet."
+      else
+        address;
+
     /**
       Given an IP address and prefix length, creates an attribute set of network parameters.
 
diff --git a/lib/network/tests.sh b/lib/network/tests.sh
index 3382d8edabfa..23cedd4297d3 100755
--- a/lib/network/tests.sh
+++ b/lib/network/tests.sh
@@ -117,13 +117,20 @@ expectEqual 'internal.ipv4._encode 3232235521' '"192.168.0.1"'
 expectFailure 'internal.ipv4._encode 4294967296' 'lib.network.ipv4._encode: [[:digit:]]+ is too large to encode into an IPv4 address.'
 expectFailure 'internal.ipv4._encode (-1)' 'lib.network.ipv4._encode: -[[:digit:]]+ cannot be encoded into an IPv4 address.'
 
+# Test basic cases for verifying an address.
+expectEqual 'internal.ipv4._verifyAddress "192.168.0.1/24"' '"192.168.0.1"'
+expectFailure 'internal.ipv4._verifyAddress "192.168.0./24"' 'lib.network.ipv4: CIDR 192.168.0./24 has an empty octet.'
+expectFailure 'internal.ipv4._verifyAddress "192.168.0/24"' 'lib.network.ipv4: CIDR 192.168.0/24 is not of the correct form.'
+expectFailure 'internal.ipv4._verifyAddress "192.168.0.256/24"' 'lib.network.ipv4: CIDR 192.168.0.256/24 has an out of bounds octet.'
+expectFailure 'internal.ipv4._verifyAddress "192.168.0.-1/24"' 'lib.network.ipv4: CIDR 192.168.0.-1/24 has an out of bounds octet.'
+
 # Test basic cases for verifying a prefix length.
 expectEqual 'internal.ipv4._verifyPrefixLength "192.168.0.1/24"' '"24"'
 expectEqual 'internal.ipv4._verifyPrefixLength "192.168.0.1"' '"32"'
-expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/"' 'lib.network.ipv4: Got a CIDR with no prefix length.'
-expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/33"' 'lib.network.ipv4: Got a CIDR with out of bounds prefix length, 33.'
-expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/-1"' 'lib.network.ipv4: Got a CIDR with out of bounds prefix length, -1.'
-expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/24/bad"' 'lib.network.ipv4: Could not verify prefix length.'
+expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/"' 'lib.network.ipv4: CIDR 192.168.0.1/ has no prefix length.'
+expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/33"' 'lib.network.ipv4: CIDR 192.168.0.1/33 has an out of bounds prefix length, 33.'
+expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/-1"' 'lib.network.ipv4: CIDR 192.168.0.1/-1 has an out of bounds prefix length, -1.'
+expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/24/bad"' 'lib.network.ipv4: Could not verify prefix length for CIDR 192.168.0.1/24/bad'
 
 # Test prefix length to subnet mask conversion.
 expectEqual 'internal.ipv4._prefixToSubnetMask "24"' '"255.255.255.0"'
