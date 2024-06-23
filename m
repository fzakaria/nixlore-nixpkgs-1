From: "woojiq" <yurii.shymon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.network: ipv6 first and last addresses in a subnet
Date: Sun, 23 Jun 2024 17:11:08 +0000
Message-ID: <322004.patch.3715b170c606@nixpkgs.nixlore.dev>
In-Reply-To: <322004@nixpkgs.nixlore.dev>
References: <322004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322004/commits/3715b170c6064e2b2704ff04ae2aae8c2cd442bb
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add functions to calculate first and last addresses.
Add unit tests.
---
 lib/network/default.nix  | 62 ++++++++++++++++++++++++++++++
 lib/network/internal.nix | 81 ++++++++++++++++++++++++++++++++++++++++
 lib/tests/network.sh     | 18 +++++++++
 3 files changed, 161 insertions(+)

diff --git a/lib/network/default.nix b/lib/network/default.nix
index 1614a63fe128..28201de9094c 100644
--- a/lib/network/default.nix
+++ b/lib/network/default.nix
@@ -92,5 +92,67 @@ in
         isValid = (builtins.tryEval (builtins.deepSeq parsed parsed)).success;
       in
       isValid;
+
+    /**
+      Calculates the first address in an IPv6 subnet.
+
+      # Type
+
+      ```
+      firstAddress :: ipv6AddrAttrs -> ipv6AddrAttrs
+      ```
+
+      # Examples
+
+      ```nix
+      firstAddress (fromString "2001:DB8::ffff/64")
+      => {
+        address = "2001:db8:0:0:0:0:0:0";
+        ...
+      }
+      ```
+
+      # Arguments
+
+      addrV6
+      : IPv6 type produced by a parser like `ipv6.fromString`.
+    */
+    firstAddress =
+      addrV6:
+      let
+        address = _ipv6.calculateFirstAddress addrV6._address addrV6.prefixLength;
+      in
+      _ipv6.makeIpv6Type address addrV6.prefixLength;
+
+    /**
+      Calculates the last address in an IPv6 subnet.
+
+      # Type
+
+      ```
+      lastAddress :: ipv6AddrAttrs -> ipv6AddrAttrs
+      ```
+
+      # Examples
+
+      ```nix
+      lastAddress (fromString "2001:DB8::ffff/64")
+      => {
+        address = "2001:db8:0:0:ffff:ffff:ffff:ffff";
+        ...
+      }
+      ```
+
+      # Arguments
+
+      addrV6
+      : IPv6 type produced by a parser like `ipv6.fromString`.
+    */
+    lastAddress =
+      addrV6:
+      let
+        address = _ipv6.calculateLastAddress addrV6._address addrV6.prefixLength;
+      in
+      _ipv6.makeIpv6Type address addrV6.prefixLength;
   };
 }
diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index d2961d0f31c0..3f945e39d6dc 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -155,6 +155,85 @@ let
       length pieces == ipv6Pieces
     ) "toStringFromExpandedIp: expected a list with ${ipv6Pieces}";
     (strings.concatMapStringsSep ":" (piece: strings.toLower (trivial.toHexString piece)) pieces);
+
+  /**
+    Raises `base` to the power of `exponent`.
+
+    # Type: int -> int -> int
+
+    ```nix
+    pow 2 3
+    => 8
+    ```
+  */
+  pow =
+    base: exponent:
+    if exponent < 0 then
+      throw "lib.network.pow: Exponent cannot be negative."
+    else if exponent == 0 then
+      1
+    else
+      lists.foldl' (acc: _: acc * base) 1 (lists.range 1 exponent);
+in
+let
+  /**
+    Calculates the first address in a subnet.
+
+    # Type: ipv6IR -> int -> ipv6IR
+
+    ```nix
+    calculateFirstAddress [8193 3512 0 0 0 0 0 65535] 16
+    => [8193 0 0 0 0 0 0 0]
+    ```
+  */
+  calculateFirstAddress =
+    addr: prefixLength:
+    let
+      prefixMask = lists.imap0 (
+        idx: piece:
+        # Generate a decimal number, which in binary format will have the format "1111111100000000", where the number of ones is equal to `bits'.
+        let
+          bits = trivial.min (trivial.max (prefixLength - ipv6PieceBits * idx) 0) ipv6PieceBits;
+          # 2^n - 2^(n-k) to pad k bits with ones on the left.
+          maskForPiece = (pow 2 ipv6PieceBits) - (pow 2 (ipv6PieceBits - bits));
+        in
+        maskForPiece
+      ) addr;
+
+      firstAddress = lists.zipListsWith (l: r: trivial.bitAnd l r) addr prefixMask;
+    in
+    firstAddress;
+
+  /**
+    Calculates the last address in a subnet.
+
+    # Type: ipv6IR -> int -> ipv6IR
+
+    ```nix
+    calculateLastAddress [8193 3512 0 0 0 0 0 65535] 16
+    => [8193 65535 65535 65535 65535 65535 65535 65535]
+    ```
+  */
+  calculateLastAddress =
+    addr: prefixLength:
+    let
+      suffixLength = ipv6Bits - prefixLength;
+      suffixMask = lists.imap0 (
+        idx: piece:
+        # Generate a decimal number, which in binary format will have the format "0000000011111111", where the number of ones is equal to `bits'.
+        let
+          bits = trivial.min (trivial.max (
+            suffixLength - ipv6PieceBits * (ipv6Pieces - idx - 1)
+          ) 0) ipv6PieceBits;
+          # 2^n - 1 to pad k bits with ones on the right.
+          maskForPiece = (pow 2 bits) - 1;
+        in
+        maskForPiece
+      ) addr;
+
+      lastAddress = lists.zipListsWith (l: r: trivial.bitOr l r) addr suffixMask;
+    in
+    lastAddress;
 in
 {
   /*
@@ -164,6 +243,8 @@ in
     one of the internal parsers, such as `parseIpv6FromString`
   */
   _ipv6 = {
+    inherit calculateFirstAddress calculateLastAddress;
+
     /*
       Creates ipv6AddrAttrs. The returned attr set contains most of the basic
       fields that a user wants to get from an address, such as the URL-formatted
diff --git a/lib/tests/network.sh b/lib/tests/network.sh
index 558599045f15..7be386638aa9 100755
--- a/lib/tests/network.sh
+++ b/lib/tests/network.sh
@@ -111,6 +111,16 @@ expectFailure '(internal._ipv6.split "::/0").prefixLength'   "IPv6 subnet should
 expectFailure '(internal._ipv6.split "::/129").prefixLength' "IPv6 subnet should be in range \[1;128\], got 129"
 expectFailure '(internal._ipv6.split "/::/").prefixLength'   "is not a valid IPv6 address in CIDR notation"
 
+expectSuccess '(internal._ipv6.calculateFirstAddress [65535 65535 65535 65535 65535 65535 65535 65535] 1)'   '[32768,0,0,0,0,0,0,0]'
+expectSuccess '(internal._ipv6.calculateFirstAddress [65535 65535 65535 65535 65535 65535 65535 65535] 16)'  '[65535,0,0,0,0,0,0,0]'
+expectSuccess '(internal._ipv6.calculateFirstAddress [65535 65535 65535 65535 65535 65535 65535 65535] 17)'  '[65535,32768,0,0,0,0,0,0]'
+expectSuccess '(internal._ipv6.calculateFirstAddress [65535 65535 65535 65535 65535 65535 65535 65535] 128)' '[65535,65535,65535,65535,65535,65535,65535,65535]'
+expectSuccess '(internal._ipv6.calculateFirstAddress [0 0 0 0 65535 65535 65535 65535] 64)'                  '[0,0,0,0,0,0,0,0]'
+
+expectSuccess '(internal._ipv6.calculateLastAddress [0 0 0 0 0 0 0 0] 1)'       '[32767,65535,65535,65535,65535,65535,65535,65535]'
+expectSuccess '(internal._ipv6.calculateLastAddress [0 0 0 0 0 0 0 0] 64)'      '[0,0,0,0,65535,65535,65535,65535]'
+expectSuccess '(internal._ipv6.calculateLastAddress [0 0 1 0 0 0 0 65535] 127)' '[0,0,1,0,0,0,0,65535]'
+
 # Library API
 expectSuccess 'ipv6.isValidIpStr "2001:DB8::ffff/64"' 'true'
 expectSuccess 'ipv6.isValidIpStr ":::ffff/64"'        'false'
@@ -121,4 +131,12 @@ expectSuccess '(ipv6.fromString "2001:DB8::ffff").addressCidr'    '"2001:db8:0:0
 expectSuccess '(ipv6.fromString "2001:DB8::ffff").url'    '"[2001:db8:0:0:0:0:0:ffff]"'
 expectSuccess '(ipv6.fromString "2001:DB8::ffff").urlWithPort 80'    '"[2001:db8:0:0:0:0:0:ffff]:80"'
 
+expectSuccess '(ipv6.firstAddress (ipv6.fromString "2001:DB8::ffff/64")).addressCidr'                          '"2001:db8:0:0:0:0:0:0/64"'
+expectSuccess '(ipv6.firstAddress (ipv6.fromString "1234:5678:90ab:cdef:fedc:ba09:8765:4321/44")).addressCidr' '"1234:5678:90a0:0:0:0:0:0/44"'
+expectSuccess '(ipv6.firstAddress (ipv6.fromString "ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff")).addressCidr'    '"ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff/128"'
+
+expectSuccess '(ipv6.lastAddress (ipv6.fromString "2001:DB8::ffff/64")).addressCidr'                          '"2001:db8:0:0:ffff:ffff:ffff:ffff/64"'
+expectSuccess '(ipv6.lastAddress (ipv6.fromString "1234:5678:90ab:cdef:fedc:ba09:8765:4321/44")).addressCidr' '"1234:5678:90af:ffff:ffff:ffff:ffff:ffff/44"'
+expectSuccess '(ipv6.lastAddress (ipv6.fromString "ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff")).addressCidr'    '"ffff:ffff:ffff:ffff:ffff:ffff:ffff:ffff/128"'
+
 echo >&2 tests ok
