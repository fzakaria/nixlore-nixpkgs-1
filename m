From: "woojiq" <yurii.shymon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib.network: add ipv6Addr type, mkNetworkingOption option
Date: Sun, 23 Jun 2024 17:11:06 +0000
Message-ID: <322004.patch.83405ebf0d00@nixpkgs.nixlore.dev>
In-Reply-To: <322004@nixpkgs.nixlore.dev>
References: <322004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322004/commits/83405ebf0d00298210514dbda801b682526d348d
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add ipv6 ipv6Addr and ipv6AddrAttrs types.
Add ipv6.isValidIpStr function to be used as the ipv6Addr type checker.
Add mkNetworkingOption that uses `coercedTo` function to convert string
IP to parsed attr set ipv6AddrAttrs.

Change the design of `ipv6.fromString` function. It used to be created
to return an attrset of data like `nextAddr`, `firstAddr`, etc. But
now it returns an attrset with a string representation of the address
(default and Cidr) and contains an internal representation. That way,
other future functions like `nextAddr` can easily take such type and
create a new one, because there is no need to reparse the string.
---
 lib/default.nix                               |  2 +-
 lib/network/default.nix                       | 83 +++++++++++++----
 lib/network/internal.nix                      | 91 ++++++++++++++-----
 lib/options.nix                               | 28 ++++++
 lib/tests/network.sh                          | 13 ++-
 lib/types.nix                                 | 33 +++++++
 .../development/option-types.section.md       | 18 ++++
 7 files changed, 225 insertions(+), 43 deletions(-)

diff --git a/lib/default.nix b/lib/default.nix
index 63a31101eee7..8cc1ce43311d 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -149,7 +149,7 @@ let
       optionAttrSetToDocList optionAttrSetToDocList'
       scrubOptionValue literalExpression literalExample
       showOption showOptionWithDefLocs showFiles
-      unknownModule mkOption mkPackageOption mkPackageOptionMD
+      unknownModule mkOption mkPackageOption mkNetworkingOption mkPackageOptionMD
       mdDoc literalMD;
     inherit (self.types) isType setType defaultTypeMerge defaultFunctor
       isOptionType mkOptionType;
diff --git a/lib/network/default.nix b/lib/network/default.nix
index e0c583ee7506..1614a63fe128 100644
--- a/lib/network/default.nix
+++ b/lib/network/default.nix
@@ -5,45 +5,92 @@ in
 {
   ipv6 = {
     /**
-      Creates an `IPv6Address` object from an IPv6 address as a string. If
-      the prefix length is omitted, it defaults to 64. The parser is limited
-      to the first two versions of IPv6 addresses addressed in RFC 4291.
-      The form "x:x:x:x:x:x:d.d.d.d" is not yet implemented. Addresses are
-      NOT compressed, so they are not always the same as the canonical text
-      representation of IPv6 addresses defined in RFC 5952.
+      Creates an `ipv6AddrAttrs` object from an `ipv6Addr` (valid ip string). If
+      the prefix length is omitted, it defaults to *128*.
+
+      The parser is limited to the first two versions of IPv6 addresses
+      addressed in RFC 4291. An alternative form that is sometimes
+      more convenient when dealing with a mixed environment of IPv4
+      "x:x:x:x:x:x:d.d.d.d" is not yet implemented.
+
+      Addresses are NOT compressed, so they are not always the same as the
+      canonical text representation of IPv6 addresses defined in RFC 5952.
+
+      The fields of the returned set may contain errors if an invalid ip string
+      was passed. So, to make sure the parsing completes successfully, you need to
+      deeply evaluate all fields using `builtins.deepSeq`.
 
       # Type
 
       ```
-      fromString :: String -> IPv6Address
+      fromString :: ipv6Addr -> ipv6AddrAttrs
       ```
 
       # Examples
 
       ```nix
-      fromString "2001:DB8::ffff/32"
+      fromString "2001:DB8::ffff/64"
       => {
         address = "2001:db8:0:0:0:0:0:ffff";
-        prefixLength = 32;
+        addressCidr = "2001:db8:0:0:0:0:0:ffff/64";
+        url = "[2001:db8:0:0:0:0:0:ffff]";
+        urlWithPort = int -> string;
+        prefixLength = 64;
       }
+      (fromString "2001:DB8::ffff/64").urlWithPort 80
+      => "[2001:db8:0:0:0:0:0:ffff]:80";
       ```
 
       # Arguments
 
-      - [addr] An IPv6 address with optional prefix length.
+      addrStr
+      : A string version of IPv6 address with optional prefix length.
     */
     fromString =
-      addr:
+      addrStr:
       let
-        splittedAddr = _ipv6.split addr;
+        splittedAddr = _ipv6.split addrStr;
+      in
+      _ipv6.makeIpv6Type splittedAddr.address splittedAddr.prefixLength;
+
+    /**
+      Checks whether a string is a valid IPv6 address, which can then be
+      safely parsed by other library functions such as `fromString`.
 
-        addrInternal = splittedAddr.address;
-        prefixLength = splittedAddr.prefixLength;
+      This is accomplished by calling `fromString` and deeply evaluating the
+      returned set of attributes to ensure that no field contains an error.
 
-        address = _ipv6.toStringFromExpandedIp addrInternal;
+      Used as a type checker for `ipv6Addr`. You probably don't want to call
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
+      isValidIpStr "2001:DB8::ffff/64"
+      => true
+      isValidIpStr "::/"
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
+        parsed = lib.network.ipv6.fromString addrStr;
+        # Several fields may contain error(_address, prefixLength), so we need
+        # to deeply evaluate the returned set to make sure the address is valid.
+        isValid = (builtins.tryEval (builtins.deepSeq parsed parsed)).success;
       in
-      {
-        inherit address prefixLength;
-      };
+      isValid;
   };
 }
diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index 3e05be90c547..d2961d0f31c0 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -14,8 +14,6 @@ let
 
   inherit (lib) lists strings trivial;
 
-  inherit (lib.lists) last;
-
   /*
     IPv6 addresses are 128-bit identifiers. The preferred form is 'x:x:x:x:x:x:x:x',
     where the 'x's are one to four hexadecimal digits of the eight 16-bit pieces of
@@ -33,7 +31,7 @@ let
     the list of strings which then can be parsed using `_parseExpanded`.
     Throws an error when the address is malformed.
 
-    # Type: String -> [ String ]
+    # Type: string -> [ string ]
 
     # Example:
 
@@ -94,7 +92,7 @@ let
     functions.
     Throws an error some element is not an u16 integer.
 
-    # Type: [ String ] -> IPv6
+    # Type: [ string ] -> ipv6IR
 
     # Example:
 
@@ -107,7 +105,7 @@ let
     addr:
     assert lib.assertMsg (
       length addr == ipv6Pieces
-    ) "parseExpandedIpv6: expected list of integers with ${ipv6Pieces} elements";
+    ) "parseExpandedIpv6: expected list of integers with ${toString ipv6Pieces} elements";
     let
       u16FromHexStr =
         hex:
@@ -126,7 +124,7 @@ let
     Parses an IPv6 address from a string to the internal representation (list
     of integers).
 
-    # Type: String -> IPv6
+    # Type: string -> ipv6IR
 
     # Example:
 
@@ -136,31 +134,82 @@ let
     ```
   */
   parseIpv6FromString = addr: parseExpandedIpv6 (expandIpv6 addr);
+
+  /**
+    Converts an internal representation of an IPv6 address (i.e, a list
+    of integers) to a string. The returned string is not a canonical
+    representation as defined in RFC 5952, i.e zeros are not compressed.
+
+    # Type: ipv6IR -> string
+
+    # Example:
+
+    ```nix
+    parseIpv6FromString [8193 3512 0 0 0 0 0 65535]
+    => "2001:db8:0:0:0:0:0:ffff"
+    ```
+  */
+  toStringFromExpandedIp =
+    pieces:
+    assert lib.assertMsg (
+      length pieces == ipv6Pieces
+    ) "toStringFromExpandedIp: expected a list with ${ipv6Pieces}";
+    (strings.concatMapStringsSep ":" (piece: strings.toLower (trivial.toHexString piece)) pieces);
 in
 {
   /*
-    Internally, an IPv6 address is stored as a list of 16-bit integers with 8
-    elements. Wherever you see `IPv6` in internal functions docs, it means that
-    it is a list of integers produced by one of the internal parsers, such as
-    `parseIpv6FromString`
+    Internally, an IPv6 address is stored as a list of 16-bit integers with
+    8 elements. Wherever you see `ipv6IR` (ipv6 internal representation) in
+    internal functions docs, it means that it is a list of integers produced by
+    one of the internal parsers, such as `parseIpv6FromString`
   */
   _ipv6 = {
-    /**
-      Converts an internal representation of an IPv6 address (i.e, a list
-      of integers) to a string. The returned string is not a canonical
-      representation as defined in RFC 5952, i.e zeros are not compressed.
+    /*
+      Creates ipv6AddrAttrs. The returned attr set contains most of the basic
+      fields that a user wants to get from an address, such as the URL-formatted
+      address, prefix length, etc.
 
-      # Type: IPv6 -> String
+      We can't just update the attrset because it contains `address` and
+      `addressCidr` strings that depend on the internal address, so when we
+      update the address we need to update all the fields.
+
+      # Type: ipv6IR -> int -> ipv6AddrAttrs
 
       # Example:
 
       ```nix
-      parseIpv6FromString [8193 3512 0 0 0 0 0 65535]
-      => "2001:db8:0:0:0:0:0:ffff"
+      makeIpv6Type [65535 0 0 0 0 0 0 0] 32
+      => {
+        address = "ffff:0:0:0:0:0:0:0";
+        address = "ffff:0:0:0:0:0:0:0/32";
+        url = "[2001:db8:0:0:0:0:0:ffff]";
+        urlWithPort = int -> string;
+        prefixLength = 32;
+        _address = [65535 0 0 0 0 0 0 0];
+      }
       ```
     */
-    toStringFromExpandedIp =
-      pieces: strings.concatMapStringsSep ":" (piece: strings.toLower (trivial.toHexString piece)) pieces;
+    makeIpv6Type =
+      _address: prefixLength:
+      let
+        address = toStringFromExpandedIp _address;
+        addressCidr = "${address}/${toString prefixLength}";
+        # RFC 2732 section-2:
+        # > To use a literal IPv6 address in a URL, the literal address should be
+        # > enclosed in "[" and "]" characters.
+        url = "[${address}]";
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
 
     /**
       Extract an address and subnet prefix length from a string. The subnet
@@ -168,7 +217,7 @@ in
       prefix length are validated and converted to an internal representation
       that can be used by other functions.
 
-      # Type: String -> [ {address :: IPv6, prefixLength :: Int} ]
+      # Type: string -> [ {address :: ipv6IR, prefixLength :: int} ]
 
       # Example:
 
@@ -196,7 +245,7 @@ in
           address = parseIpv6FromString (head splitted);
           prefixLength =
             let
-              n = strings.toInt (last splitted);
+              n = strings.toInt (lists.last splitted);
             in
             if 1 <= n && n <= ipv6Bits then
               n
diff --git a/lib/options.nix b/lib/options.nix
index f4d0d9d36cfc..15749687efd3 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -220,6 +220,34 @@ rec {
           (if isList example then "${pkgsText}." + concatStringsSep "." example else example);
       });
 
+  /**
+    Creates an Option attribute set for an option that specifies IP address.
+    The difference with `lib.mkOption` is that the `type` field must be an integer version of the IP address used.
+
+    # Examples:
+
+    ```nix
+    mkNetworkingOption {
+      default = "::";
+      type = 6;
+    }
+    => {..., default = "::"; type = lib.types.coercedTo lib.types.ipv6Addr lib.ipv6.fromString lib.ipv6AddAttrs; }
+    ```
+  */
+  mkNetworkingOption =
+    attrSet:
+    let
+      ver = toString attrSet.type;
+    in
+    lib.mkOption (
+      attrSet
+      // {
+        type =
+          lib.types.coercedTo lib.types."ipv${ver}Addr" lib."ipv${ver}".fromString
+            lib.types."ipv${ver}AddrAttrs";
+      }
+    );
+
   /* Deprecated alias of mkPackageOption, to be removed in 25.05.
      Previously used to create options with markdown documentation, which is no longer required.
   */
diff --git a/lib/tests/network.sh b/lib/tests/network.sh
index 54ca476d2deb..558599045f15 100755
--- a/lib/tests/network.sh
+++ b/lib/tests/network.sh
@@ -91,7 +91,7 @@ expectSuccess '(internal._ipv6.split "1:1:1:1:1:1:1::").address'
 expectSuccess '(internal._ipv6.split "1:1:1:1::1:1:1").address'                          '[1,1,1,1,0,1,1,1]'
 expectSuccess '(internal._ipv6.split "1::1").address'                                    '[1,0,0,0,0,0,0,1]'
 
-expectFailure 'internal._ipv6.split "0:0:0:0:0:0:0:-1"' "contains malformed characters for IPv6 address"
+expectFailure 'internal._ipv6.split "0:0:0:0:0:0:0:-1"'  "contains malformed characters for IPv6 address"
 expectFailure 'internal._ipv6.split "::0:"'              "is not a valid IPv6 address"
 expectFailure 'internal._ipv6.split ":0::"'              "is not a valid IPv6 address"
 expectFailure 'internal._ipv6.split "0::0:"'             "is not a valid IPv6 address"
@@ -100,6 +100,7 @@ expectFailure 'internal._ipv6.split "0:0:0:0:0:0:0:0:0"' "is not a valid IPv6 ad
 expectFailure 'internal._ipv6.split "0:0:0:0:0:0:0:0:"'  "is not a valid IPv6 address"
 expectFailure 'internal._ipv6.split "::0:0:0:0:0:0:0:0"' "is not a valid IPv6 address"
 expectFailure 'internal._ipv6.split "0::0:0:0:0:0:0:0"'  "is not a valid IPv6 address"
+expectFailure 'internal._ipv6.split ":::ffff/64"'        "is not a valid IPv6 address"
 expectFailure 'internal._ipv6.split "::10000"'           "0x10000 is not a valid u16 integer"
 
 expectSuccess '(internal._ipv6.split "::").prefixLength'     '128'
@@ -111,7 +112,13 @@ expectFailure '(internal._ipv6.split "::/129").prefixLength' "IPv6 subnet should
 expectFailure '(internal._ipv6.split "/::/").prefixLength'   "is not a valid IPv6 address in CIDR notation"
 
 # Library API
-expectSuccess 'lib.network.ipv6.fromString "2001:DB8::ffff/64"' '{"address":"2001:db8:0:0:0:0:0:ffff","prefixLength":64}'
-expectSuccess 'lib.network.ipv6.fromString "1234:5678:90ab:cdef:fedc:ba09:8765:4321/44"' '{"address":"1234:5678:90ab:cdef:fedc:ba09:8765:4321","prefixLength":44}'
+expectSuccess 'ipv6.isValidIpStr "2001:DB8::ffff/64"' 'true'
+expectSuccess 'ipv6.isValidIpStr ":::ffff/64"'        'false'
+
+expectSuccess '(ipv6.fromString "2001:DB8::ffff/64").address'     '"2001:db8:0:0:0:0:0:ffff"'
+expectSuccess '(ipv6.fromString "2001:DB8::ffff/64").addressCidr' '"2001:db8:0:0:0:0:0:ffff/64"'
+expectSuccess '(ipv6.fromString "2001:DB8::ffff").addressCidr'    '"2001:db8:0:0:0:0:0:ffff/128"'
+expectSuccess '(ipv6.fromString "2001:DB8::ffff").url'    '"[2001:db8:0:0:0:0:0:ffff]"'
+expectSuccess '(ipv6.fromString "2001:DB8::ffff").urlWithPort 80'    '"[2001:db8:0:0:0:0:0:ffff]:80"'
 
 echo >&2 tests ok
diff --git a/lib/types.nix b/lib/types.nix
index ae482eeef751..6f211a93bd2b 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -61,6 +61,8 @@ let
     boolToString
     ;
 
+  inherit (lib.network) ipv6;
+
   inherit (lib.modules)
     mergeDefinitions
     fixupOptionType
@@ -770,6 +772,37 @@ rec {
       nestedTypes.elemType = elemType;
     };
 
+    # Network types
+    ipv6Addr =
+      elemType:
+      mkOptionType {
+        name = "ipv6Addr";
+        description = "Valid IPv6 address string";
+        descriptionClass = "noun";
+        check = ipv6.isValidIpStr;
+        merge = mergeEqualOption;
+      };
+
+    ipv6AddrAttrs =
+      elemType:
+      mkOptionType {
+        name = "ipv6AddrAttrs";
+        description = "Attribute set of parsed IPv6 address";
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
     # A submodule (like typed attribute set). See NixOS manual.
     submodule = modules: submoduleWith {
       shorthandOnlyDefinesConfig = true;
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index b44a84553b37..ecae4084d1f3 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -211,6 +211,24 @@ merging is handled.
     definitions cannot be merged. The regular expression is processed
     using `builtins.match`.
 
+## Network types {#sec-option-types-network}
+
+Types used in the network library.
+
+`types.ipv6AddrStr`
+
+:   A string that is a valid IPv6 address. Used as input to the
+    `lib.network.ipv6.fromString` ipv6 parser.
+
+`types.ipv6AddrAttrs`
+
+:   An attribute set contains the internal representation of an IPv6 address,
+    subnet prefix length and different string representations of the address:
+    default one, cidr notation, url and url with port. Can be created from a
+    string using a parsing function like `lib.network.ipv6.fromString`. Most
+    network library functions accept this type because it already contains a
+    parsed address.
+
 ## Submodule types {#sec-option-types-submodule}
 
 Submodules are detailed in [Submodule](#section-option-types-submodule).
