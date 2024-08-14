From: "woojiq" <yurii.shymon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.network: add ipv4 parser and ipv4Addr type
Date: Wed, 14 Aug 2024 09:42:51 +0000
Message-ID: <334579.patch.6f47ab79ba95@nixpkgs.nixlore.dev>
In-Reply-To: <334579@nixpkgs.nixlore.dev>
References: <334579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334579/commits/6f47ab79ba955c26bac8878159370934c9d4f924
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add ipv4 ipv4Addr and ipv4AddrAttrs types.
Add ipv4.isValidIpStr function to be used as the ipv4Addr type checker.
Add unit tests for ipv4 parser.
---
 lib/network/default.nix                       |  85 +++++++++-
 lib/network/internal.nix                      | 159 +++++++++++++++++-
 lib/options.nix                               |   3 +-
 lib/tests/network.sh                          |  20 +++
 lib/types.nix                                 |  33 +++-
 .../development/option-types.section.md       |  14 ++
 6 files changed, 307 insertions(+), 7 deletions(-)

diff --git a/lib/network/default.nix b/lib/network/default.nix
index 1614a63fe128..aa1cf09910b9 100644
--- a/lib/network/default.nix
+++ b/lib/network/default.nix
@@ -1,8 +1,91 @@
 { lib }:
 let
-  inherit (import ./internal.nix { inherit lib; }) _ipv6;
+  inherit (import ./internal.nix { inherit lib; }) _ipv4 _ipv6;
 in
 {
+  ipv4 = {
+    /**
+      Creates an `ipv4AddrAttrs` object from an `ipv4Addr` (valid ip string). If
+      the prefix length is omitted, it defaults to *32*.
+
+      The fields of the returned set may contain errors if an invalid ip string
+      was passed. So, to make sure the parsing completes successfully, you need to
+      deeply evaluate all fields using `builtins.deepSeq`.
+
+      # Type
+
+      ```
+      fromString :: ipv4Addr -> ipv4AddrAttrs
+      ```
+
+      # Examples
+
+      ```nix
+      fromString "192.0.2.0/24"
+      => {
+        address = "192.0.2.0";
+        addressCidr = "192.0.2.0/24";
+        url = "192.0.2.0";
+        urlWithPort = int -> string;
+        prefixLength = 24;
+      }
+      (fromString "192.0.2.0").urlWithPort 80
+      => "192.0.2.0:80";
+      ```
+
+      # Arguments
+
+      addrStr
+      : A string version of IPv4 address with optional prefix length.
+    */
+    fromString =
+      addrStr:
+      let
+        splittedAddr = _ipv4.split addrStr;
+      in
+      _ipv4.makeIpv4Type splittedAddr.address splittedAddr.prefixLength;
+
+    /**
+      Checks whether a string is a valid IPv4 address, which can then be
+      safely parsed by other library functions such as `fromString`.
+
+      This is accomplished by calling `fromString` and deeply evaluating the
+      returned set of attributes to ensure that no field contains an error.
+
+      Used as a type checker for `ipv4Addr`. You probably don't want to call
+      it directly.
+
+      # Type
+
+      ```
+      isValidIpStr :: string -> bool
+      ```
+
+      # Examples
+
+      ```nix
+      isValidIpStr "192.0.2.0/32"
+      => true
+      isValidIpStr "256.0.0.0/64"
+      => false
+      ```
+
+      # Arguments
+
+      addrStr
+      : A string version of IPv6 address with optional prefix length.
+    */
+    isValidIpStr =
+      addrStr:
+      let
+        parsed = lib.network.ipv4.fromString addrStr;
+        # Several fields may contain error(_address, prefixLength), so we need
+        # to deeply evaluate the returned set to make sure the address is valid.
+        isValid = (builtins.tryEval (builtins.deepSeq parsed parsed)).success;
+      in
+      isValid;
+  };
+
   ipv6 = {
     /**
       Creates an `ipv6AddrAttrs` object from an `ipv6Addr` (valid ip string). If
diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index d2961d0f31c0..c4540807f084 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -14,6 +14,15 @@ let
 
   inherit (lib) lists strings trivial;
 
+  /*
+    IPv4 uses a 32-bit address space which provides 4,294,967,296 unique
+    addresses. Format, known as dotted decimal, is x.x.x.x, where each x can be any
+    value between 0 and 255.
+  */
+  ipv4Bits = 32;
+  ipv4Pieces = 4; # 'x.x.x.x'
+  ipv4PieceBits = 8; # One piece in range from 0 to 255.
+  ipv4PieceMaxValue = 255; # 2^8 - 1
   /*
     IPv6 addresses are 128-bit identifiers. The preferred form is 'x:x:x:x:x:x:x:x',
     where the 'x's are one to four hexadecimal digits of the eight 16-bit pieces of
@@ -120,6 +129,38 @@ let
     map (piece: u16FromHexStr piece) addr;
 in
 let
+  /**
+    Parses an IPv4 address from a string to the internal representation (list
+    of integers).
+
+    # Type: string -> ipv4IR
+
+    # Example:
+
+    ```nix
+    parseIpv4FromString "192.0.2.0"
+    => [192 0 2 0]
+    ```
+  */
+  parseIpv4FromString =
+    addr:
+    let
+      expanded = strings.splitString "." addr;
+    in
+    if length expanded != ipv4Pieces then
+      throw "${addr} is not a valid IPv4 address"
+    else
+      map (
+        piece:
+        let
+          pieceInt = strings.toInt piece;
+        in
+        if pieceInt < 0 || pieceInt > ipv4PieceMaxValue then
+          throw "IPv4 octets should be in range [0; ${toString ipv4PieceMaxValue}], instead ${piece} got"
+        else
+          pieceInt
+      ) expanded;
+
   /**
     Parses an IPv6 address from a string to the internal representation (list
     of integers).
@@ -135,6 +176,26 @@ let
   */
   parseIpv6FromString = addr: parseExpandedIpv6 (expandIpv6 addr);
 
+  /**
+    Converts an internal representation of an IPv4 address (i.e, a list
+    of integers) to a string.
+
+    # Type: ipv4IR -> string
+
+    # Example:
+
+    ```nix
+    parseIpv4FromString [192 0 2 0]
+    => "192.0.2.0"
+    ```
+  */
+  toStringFromExpandedIpv4 =
+    pieces:
+    assert lib.assertMsg (
+      length pieces == ipv4Pieces
+    ) "toStringFromExpandedIp4: expected a list with ${ipv4Pieces}";
+    strings.concatMapStringsSep "." (piece: toString piece) pieces;
+
   /**
     Converts an internal representation of an IPv6 address (i.e, a list
     of integers) to a string. The returned string is not a canonical
@@ -149,14 +210,104 @@ let
     => "2001:db8:0:0:0:0:0:ffff"
     ```
   */
-  toStringFromExpandedIp =
+  toStringFromExpandedIpv6 =
     pieces:
     assert lib.assertMsg (
       length pieces == ipv6Pieces
-    ) "toStringFromExpandedIp: expected a list with ${ipv6Pieces}";
+    ) "toStringFromExpandedIpv6: expected a list with ${ipv6Pieces}";
     (strings.concatMapStringsSep ":" (piece: strings.toLower (trivial.toHexString piece)) pieces);
 in
 {
+  _ipv4 = {
+    /*
+      Creates ipv4AddrAttrs. The returned attr set contains most of the basic
+      fields that a user wants to get from an address, such as the URL-formatted
+      address, prefix length, etc.
+
+      The returned attrset contains the same values in multiple
+      fields (such as URL and address), this is done to be consistent with
+      `lib.network._ipv6.makeIpv6Type`.
+
+      # Type: ipv4IR -> int -> ipv4AddrAttrs
+
+      # Example:
+
+      ```nix
+      makeIpv4Type [192 0 2 0] 32
+      => {
+        address = "192.0.2.0";
+        addressCidr = "192.0.2.0/32";
+        url = "192.0.2.0";
+        urlWithPort = int -> string;
+        prefixLength = 32;
+        _address = [192 0 2 0];
+      }
+      ```
+    */
+    makeIpv4Type =
+      _address: prefixLength:
+      let
+        address = toStringFromExpandedIpv4 _address;
+        addressCidr = "${address}/${toString prefixLength}";
+        url = "${address}";
+        urlWithPort = port: "${url}:${toString port}";
+      in
+      {
+        inherit
+          address
+          addressCidr
+          prefixLength
+          url
+          urlWithPort
+          _address
+          ;
+      };
+
+    /**
+      Extract an address and subnet prefix length from a string. The subnet
+      prefix length is optional and defaults to 32. The resulting address and
+      prefix length are validated and converted to an internal representation
+      that can be used by other functions.
+
+      # Type: string -> [ {address :: ipv4IR, prefixLength :: int} ]
+
+      # Example:
+
+      ```nix
+      split "192.0.2.0/32"
+      => {
+        address = [192 0 2 0];
+        prefixLength = 32;
+      }
+      ```
+    */
+    split =
+      addr:
+      let
+        splitted = strings.splitString "/" addr;
+        splittedLength = length splitted;
+      in
+      if splittedLength == 1 then # [ ip ]
+        {
+          address = parseIpv4FromString addr;
+          prefixLength = ipv4Bits;
+        }
+      else if splittedLength == 2 then # [ ip subnet ]
+        {
+          address = parseIpv4FromString (head splitted);
+          prefixLength =
+            let
+              n = strings.toInt (lists.last splitted);
+            in
+            if 1 <= n && n <= ipv4Bits then
+              n
+            else
+              throw "${addr} IPv4 subnet should be in range [1; ${toString ipv4Bits}], got ${toString n}";
+        }
+      else
+        throw "${addr} is not a valid IPv4 address in CIDR notation";
+  };
+
   /*
     Internally, an IPv6 address is stored as a list of 16-bit integers with
     8 elements. Wherever you see `ipv6IR` (ipv6 internal representation) in
@@ -181,7 +332,7 @@ in
       makeIpv6Type [65535 0 0 0 0 0 0 0] 32
       => {
         address = "ffff:0:0:0:0:0:0:0";
-        address = "ffff:0:0:0:0:0:0:0/32";
+        addressCidr = "ffff:0:0:0:0:0:0:0/32";
         url = "[2001:db8:0:0:0:0:0:ffff]";
         urlWithPort = int -> string;
         prefixLength = 32;
@@ -192,7 +343,7 @@ in
     makeIpv6Type =
       _address: prefixLength:
       let
-        address = toStringFromExpandedIp _address;
+        address = toStringFromExpandedIpv6 _address;
         addressCidr = "${address}/${toString prefixLength}";
         # RFC 2732 section-2:
         # > To use a literal IPv6 address in a URL, the literal address should be
diff --git a/lib/options.nix b/lib/options.nix
index 15749687efd3..2e5148bff946 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -222,7 +222,8 @@ rec {
 
   /**
     Creates an Option attribute set for an option that specifies IP address.
-    The difference with `lib.mkOption` is that the `type` field must be an integer version of the IP address used.
+    The difference with `lib.mkOption` is that the `type` field must be an
+    integer version of the IP address used.
 
     # Examples:
 
diff --git a/lib/tests/network.sh b/lib/tests/network.sh
index 558599045f15..f70503888581 100755
--- a/lib/tests/network.sh
+++ b/lib/tests/network.sh
@@ -78,6 +78,15 @@ expectFailure() {
 }
 
 # Internal functions
+expectSuccess '(internal._ipv4.split "192.0.2.0").address'              '[192,0,2,0]'
+expectSuccess '(internal._ipv4.split "192.0.2.0").prefixLength'         '32'
+expectSuccess '(internal._ipv4.split "255.255.255.255/1").prefixLength' '1'
+
+expectFailure 'internal._ipv4.split "256.0.0.0"'                        "IPv4 octets should be in range \[0; 255\], instead 256 got"
+expectFailure '(internal._ipv4.split "255.255.255.255/0").prefixLength' "IPv4 subnet should be in range \[1; 32\], got 0"
+expectFailure 'internal._ipv4.split "0.0.0"'                            "is not a valid IPv4 address"
+
+
 expectSuccess '(internal._ipv6.split "0:0:0:0:0:0:0:0").address'                         '[0,0,0,0,0,0,0,0]'
 expectSuccess '(internal._ipv6.split "000a:000b:000c:000d:000e:000f:ffff:aaaa").address' '[10,11,12,13,14,15,65535,43690]'
 expectSuccess '(internal._ipv6.split "::").address'                                      '[0,0,0,0,0,0,0,0]'
@@ -112,6 +121,17 @@ expectFailure '(internal._ipv6.split "::/129").prefixLength' "IPv6 subnet should
 expectFailure '(internal._ipv6.split "/::/").prefixLength'   "is not a valid IPv6 address in CIDR notation"
 
 # Library API
+
+expectSuccess '(ipv4.fromString "192.0.2.0/24").address'        '"192.0.2.0"'
+expectSuccess '(ipv4.fromString "192.0.2.0/24").addressCidr'    '"192.0.2.0/24"'
+expectSuccess '(ipv4.fromString "192.0.2.0").addressCidr'       '"192.0.2.0/32"'
+expectSuccess '(ipv4.fromString "192.0.2.0").url'               '"192.0.2.0"'
+expectSuccess '(ipv4.fromString "192.0.2.0").urlWithPort 80'    '"192.0.2.0:80"'
+
+expectSuccess 'ipv4.isValidIpStr "2001:DB8::ffff/64"' 'false'
+expectSuccess 'ipv4.isValidIpStr "0.0.0.0/12"'        'true'
+
+
 expectSuccess 'ipv6.isValidIpStr "2001:DB8::ffff/64"' 'true'
 expectSuccess 'ipv6.isValidIpStr ":::ffff/64"'        'false'
 
diff --git a/lib/types.nix b/lib/types.nix
index 6f211a93bd2b..f39406c885c2 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -61,7 +61,7 @@ let
     boolToString
     ;
 
-  inherit (lib.network) ipv6;
+  inherit (lib.network) ipv4 ipv6;
 
   inherit (lib.modules)
     mergeDefinitions
@@ -773,6 +773,16 @@ rec {
     };
 
     # Network types
+    ipv4Addr =
+      elemType:
+      mkOptionType {
+        name = "ipv4Addr";
+        description = "Valid IPv4 address string";
+        descriptionClass = "noun";
+        check = ipv4.isValidIpStr;
+        merge = mergeEqualOption;
+      };
+
     ipv6Addr =
       elemType:
       mkOptionType {
@@ -783,6 +793,27 @@ rec {
         merge = mergeEqualOption;
       };
 
+    ipv4AddrAttrs =
+      elemType:
+      mkOptionType {
+        name = "ipv4AddrAttrs";
+        description = "Attribute set of parsed IPv4 address";
+        descriptionClass = "noun";
+        check =
+          v:
+          isAttrs v
+          && all (el: hasAttr el v) [
+            "address"
+            "addressCidr"
+            "url"
+            "urlWithPort"
+            "prefixLength"
+            "_address"
+          ];
+        merge = mergeEqualOption;
+      };
+
+
     ipv6AddrAttrs =
       elemType:
       mkOptionType {
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index acd1918c74d9..3b8ed4293649 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -215,6 +215,20 @@ merging is handled.
 
 Types provided by the network library.
 
+`types.ipv4AddrStr`
+
+:   A string that is a valid IPv4 address. Used as input to the
+    `lib.network.ipv4.fromString` ipv6 parser.
+
+`types.ipv4AddrAttrs`
+
+:   An attribute set contains the internal representation of an IPv4 address,
+    subnet prefix length and different string representations of the address:
+    default one, cidr notation, url and url with port. Can be created from a
+    string using a parsing function like `lib.network.ipv4.fromString`. Most
+    network library functions accept this type because it already contains a
+    parsed address.
+
 `types.ipv6AddrStr`
 
 :   A string that is a valid IPv6 address. Used as input to the
