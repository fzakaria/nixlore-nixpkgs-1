From: "woojiq" <yurii.shymon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib.network: ipv6 next address
Date: Sun, 23 Jun 2024 17:11:09 +0000
Message-ID: <322004.patch.ac56c456ebe4@nixpkgs.nixlore.dev>
In-Reply-To: <322004@nixpkgs.nixlore.dev>
References: <322004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322004/commits/ac56c456ebe4901c561d3ebf1c98fbd970aea753
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a functions to calculate the next address from the specified or null.
Add unit tests.
---
 lib/network/default.nix  | 31 +++++++++++++++++
 lib/network/internal.nix | 75 +++++++++++++++++++++++++++++++++++++++-
 lib/tests/network.sh     | 16 +++++++++
 3 files changed, 121 insertions(+), 1 deletion(-)

diff --git a/lib/network/default.nix b/lib/network/default.nix
index 28201de9094c..bdeebbba2b2d 100644
--- a/lib/network/default.nix
+++ b/lib/network/default.nix
@@ -154,5 +154,36 @@ in
         address = _ipv6.calculateLastAddress addrV6._address addrV6.prefixLength;
       in
       _ipv6.makeIpv6Type address addrV6.prefixLength;
+
+    /**
+      Calculates the next address in an IPv6 subnet. If this is the last address, null is returned.
+
+      # Type
+
+      ```
+      nextAddress :: ipv6AddrAttrs -> (ipv6AddrAttrs | null)
+      ```
+
+      # Examples
+
+      ```nix
+      nextAddress (fromString "2001:DB8::ffff/64")
+      => {
+        address = "2001:db8:0:0:0:0:1:0";
+        ...
+      }
+      ```
+
+      # Arguments
+
+      addrV6
+      : IPv6 type produced by a parser like `ipv6.fromString`.
+    */
+    nextAddress =
+      addrV6:
+      let
+        address = _ipv6.calculateNextAddress addrV6._address addrV6.prefixLength;
+      in
+      if address == null then null else _ipv6.makeIpv6Type address addrV6.prefixLength;
   };
 }
diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index 3f945e39d6dc..04dc99e5412f 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -118,6 +118,49 @@ let
           throw "0x${hex} is not a valid u16 integer";
     in
     map (piece: u16FromHexStr piece) addr;
+
+  /**
+    Returns a new list where each element is taken modulo `mod`. The algorithm
+    starts with the last element, the last element becomes the remainder of `mod`
+    and adds an quotient part to the previous element.
+
+    # Type: int -> [ int ] -> [ int ]
+
+    # Example:
+
+    ```nix
+    modList 10 [9 10]
+    => [1 0 0]
+    modList 3 [1 2 10]
+    => [2 2 1]
+    ```
+  */
+  modList =
+    mod: list:
+    assert lib.assertMsg (mod > 0) "modList: module must be positive integer";
+    let
+      modListRec =
+        add: mod: list:
+        let
+          listLen = length list;
+        in
+        if listLen == 0 then
+          if add == 0 then [ ] else [ add ]
+        else
+          # Create a new list. The last element is the remainder and add the
+          # quotient to the previous element.
+          let
+            newValue = lists.last list + add;
+            newList = lists.take (listLen - 1) list;
+          in
+          let
+            quot = newValue / mod;
+            rem = trivial.mod newValue mod;
+            prefix = modListRec quot mod newList;
+          in
+          prefix ++ [ rem ];
+    in
+    modListRec 0 mod list;
 in
 let
   /**
@@ -234,8 +277,38 @@ let
       lastAddress = lists.zipListsWith (l: r: trivial.bitOr l r) addr suffixMask;
     in
     lastAddress;
+
+  /**
+    Calculates the next address. Returns null if the passed address is the
+    last one.
+
+    # Type: ipv6IR -> int -> ipv6IR
+
+    # Example:
+
+    ```nix
+    calculateNextAddress [8193 3512 0 0 0 0 0 65535]
+    => [8193 3512 0 0 0 0 1 0]
+    ```
+  */
+  calculateNextAddress =
+    addr: prefixLength:
+    if addr == calculateLastAddress addr prefixLength then
+      null
+    else
+      let
+        # Add one to the last piece of the address, then take the modulus - if
+        # it's greater than 65535, make it 0 and add one to the penultimate piece.
+        newAddr = (lists.take (length addr - 1) addr) ++ [ (lists.last addr + 1) ];
+        nextAddr = modList (ipv6PieceMaxValue + 1) newAddr;
+      in
+      nextAddr;
 in
 {
+  _common = {
+    inherit modList;
+  };
+
   /*
     Internally, an IPv6 address is stored as a list of 16-bit integers with
     8 elements. Wherever you see `ipv6IR` (ipv6 internal representation) in
@@ -243,7 +316,7 @@ in
     one of the internal parsers, such as `parseIpv6FromString`
   */
   _ipv6 = {
-    inherit calculateFirstAddress calculateLastAddress;
+    inherit calculateFirstAddress calculateLastAddress calculateNextAddress;
 
     /*
       Creates ipv6AddrAttrs. The returned attr set contains most of the basic
diff --git a/lib/tests/network.sh b/lib/tests/network.sh
index 7be386638aa9..811a954a8b37 100755
--- a/lib/tests/network.sh
+++ b/lib/tests/network.sh
@@ -121,6 +121,18 @@ expectSuccess '(internal._ipv6.calculateLastAddress [0 0 0 0 0 0 0 0] 1)'
 expectSuccess '(internal._ipv6.calculateLastAddress [0 0 0 0 0 0 0 0] 64)'      '[0,0,0,0,65535,65535,65535,65535]'
 expectSuccess '(internal._ipv6.calculateLastAddress [0 0 1 0 0 0 0 65535] 127)' '[0,0,1,0,0,0,0,65535]'
 
+expectSuccess '(internal._ipv6.calculateNextAddress [0 0 0 0 0 0 0 0]) 64'                                 '[0,0,0,0,0,0,0,1]'
+expectSuccess '(internal._ipv6.calculateNextAddress [0 0 0 0 0 0 0 65535]) 64'                             '[0,0,0,0,0,0,1,0]'
+expectSuccess '(internal._ipv6.calculateNextAddress [0 0 0 0 0 0 0 65535]) 112'                            'null'
+
+expectSuccess '(internal._common.modList 10 [0 0])' '[0,0]'
+expectSuccess '(internal._common.modList 10 [0 100])' '[1,0,0]'
+expectSuccess '(internal._common.modList 10 [9 9 9 10])' '[1,0,0,0,0]'
+expectSuccess '(internal._common.modList 10 [10 0 0 10])' '[1,0,0,1,0]'
+expectSuccess '(internal._common.modList 10 [])' '[]'
+
+expectFailure '(internal._common.modList (-1) [])' 'module must be positive integer'
+
 # Library API
 expectSuccess 'ipv6.isValidIpStr "2001:DB8::ffff/64"' 'true'
 expectSuccess 'ipv6.isValidIpStr ":::ffff/64"'        'false'
@@ -139,4 +151,8 @@ expectSuccess '(ipv6.lastAddress (ipv6.fromString "2001:DB8::ffff/64")).addressC
 expectSuccess '(ipv6.lastAddress (ipv6.fromString "1234:5678:90ab:cdef:fedc:ba09:8765:4321/44")).addressCidr' '"1234:5678:90af:ffff:ffff:ffff:ffff:ffff/44"'
 expectSuccess '(ipv6.lastAddress (ipv6.fromString "ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff")).addressCidr'    '"ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff/128"'
 
+expectSuccess '(ipv6.nextAddress (ipv6.fromString "2001:DB8::ffff/64")).addressCidr'                          '"2001:db8:0:0:0:0:1:0/64"'
+expectSuccess '(ipv6.nextAddress (ipv6.fromString "1234:5678:90ab:cdef:fedc:ba09:8765:4321/44")).addressCidr' '"1234:5678:90ab:cdef:fedc:ba09:8765:4322/44"'
+expectSuccess '(ipv6.nextAddress (ipv6.fromString "ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff/1"))'              'null'
+
 echo >&2 tests ok
