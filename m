From: "woojiq" <yurii.shymon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.network: add network library README.md
Date: Sun, 23 Jun 2024 17:11:07 +0000
Message-ID: <322004.patch.93c34c9b98bb@nixpkgs.nixlore.dev>
In-Reply-To: <322004@nixpkgs.nixlore.dev>
References: <322004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322004/commits/93c34c9b98bb46e6544e6478b798a6ca0d130dbb
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

README.md explains the design and purpose of the network library. At the
time of writing, IPv4 functionality is not yet merged.
---
 doc/doc-support/lib-function-docs.nix         |  4 +
 lib/README.md                                 |  4 +
 lib/network/README.md                         | 80 +++++++++++++++++++
 .../development/option-types.section.md       |  2 +-
 4 files changed, 89 insertions(+), 1 deletion(-)
 create mode 100644 lib/network/README.md

diff --git a/doc/doc-support/lib-function-docs.nix b/doc/doc-support/lib-function-docs.nix
index 8c9673d887bf..96f97d7effca 100644
--- a/doc/doc-support/lib-function-docs.nix
+++ b/doc/doc-support/lib-function-docs.nix
@@ -84,6 +84,10 @@
       name = "derivations";
       description = "miscellaneous derivation-specific functions";
     }
+    {
+      name = "network";
+      description = "networking functions";
+    }
   ],
 }:
 
diff --git a/lib/README.md b/lib/README.md
index 1cf10670ecb2..448066e3f1a1 100644
--- a/lib/README.md
+++ b/lib/README.md
@@ -27,6 +27,7 @@ Most files in this directory are definitions of sub-libraries, but there are a f
   - All other files in this directory exist to support the tests
 - [`systems`](systems): The `lib.systems` sub-library, structured into a directory instead of a file due to its complexity
 - [`path`](path): The `lib.path` sub-library, which includes tests as well as a document describing the design goals of `lib.path`
+- [`network`](network): The `lib.network` sub-library, which mostly includes functions to work with IP addresses
 - All other files in this directory are sub-libraries
 
 ### Module system
@@ -136,6 +137,9 @@ path/tests/prop.sh
 
 # Run the lib.fileset tests
 fileset/tests.sh
+
+# Run the lib.network tests
+network/tests.sh
 ```
 
 ## Commit conventions
diff --git a/lib/network/README.md b/lib/network/README.md
new file mode 100644
index 000000000000..d3fcc8e3a604
--- /dev/null
+++ b/lib/network/README.md
@@ -0,0 +1,80 @@
+# Network library
+
+## General
+
+This document explains why the `lib.network` library is designed the way it is.
+
+This library is intended mainly for working with IP addresses, finding derived
+information. The library is divided into IPv4 and IPv6. There are two types
+that can be used in modules: `ipv4Addr`, `ipv6Addr` that can be used in modules:
+`ipv4Addr`, `ipv6Addr`. Each type represent a string that is a valid ip address.
+
+To use types in a module system, use `mkNetworkingOption` with `type = 4`
+or `type = 6`. Internally, it converts the supplied string version of an IP
+address to a parsed version using the `lib.ipv${version}.fromString` function.
+The returned `ipv4AddrAttrs` or `ipv6AddrAttrs` contains different versions
+of the parsed IP address strings and the internal representation of the parsed
+addresses. So other functions from the network library can easily use the IP
+address without re-parsing.
+
+Structure of `ipv${version}AddrAttr`:
+* `address`: a string representation of an IP address without prefix length. Example: `"2001:0000:130f:0000:0000:09c0:876a:130b"`.
+  See [String representation].
+* `addressCidr`: a string representation of an IP address with prefix length. Example: `"2001:0000:130f:0000:0000:09c0:876a:130b/64"`.
+* `url`: a string representation used in URL's syntax. Example: `"[2001:0000:130f:0000:0000:09c0:876a:130b]"`.
+* `urlWithPort`: a function that consumes port and appends port to the url representation. Example: `"[2001:0000:130f:0000:0000:09c0:876a:130b]:80"`.
+* `prefixLength`: subnet size. Example: 64.
+* `_address`: an internal representation of an IP address, which is used by network functions. Example: `[8193 0 4879 0 0 2496 34666 4875]`
+  See [Internal representation].
+
+## Design
+
+### IP Parser
+[IP Parser]: #ip-parser
+
+IP addresses do not have a single unified representation. There is a "default"
+IP address such as `192.168.0.1` or CIDR notation `192.168.0.1/32`. IPv6
+addresses have even more different variations and compressions. In order not
+to complicate the life of the end user, the network library provides only two
+functions `fromString` (one for ipv4 and one for ipv6) that analyzes the various
+parameters and determines by itself what the current structure is. For example,
+if the IP address contains the prefix length character "/", then the function
+will parse the address in CIDR notation. If the prefix length is missing, the
+default length will be set.
+
+Note: Currently IPv6 parser doesn't support an alternative form that is
+sometimes more convenient when dealing with a mixed environment of IPv4 and IPv6
+nodes is `x:x:x:x:x:x:d.d.d.d` defined in [IP Version 6 Addressing Architecture RFC 4291][RFC 4291].
+
+[RFC 4291]: https://datatracker.ietf.org/doc/html/rfc4291#section-2.2
+
+### Internal representation
+[Internal representation]: #internal-representation
+
+End users want to work with IP addresses as strings most of the time. But
+strings are not easy to work with. Internal functions are much more comfortable
+working with a list of integers that can only be parsed once, then worked with
+and stored hidden. You can easily convert such data backto a string.
+See [String representation]. In the code, every time you see `ipv6IR` - it means
+that it is an internal representation / list of integers.
+
+### String representation
+[String representation]: #string-representation
+
+For IPv4, everything is simple - join all octets with a colon and add prefix
+length for `addressCidr`.
+
+For IPv6, everything is much more complicated. It can be presented in different
+ ways: lowercase or uppercase, with compression or without, etc. Read the
+[A Recommendation for IPv6 Address Text Representation RFC 5952][RFC 5952] to
+ understand the problem.
+
+Since in most cases IP addresses are used in configurations, there is no point
+in doing compression. After all operations, the address that can be written `::`
+will look like `0:0:0:0:0:0:0:0`. This greatly simplifies the library.
+
+[RFC 5952]: https://datatracker.ietf.org/doc/html/rfc5952
+
+## Other implementations and references
+
+- [Rust](https://doc.rust-lang.org/std/net/enum.IpAddr.html)
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index ecae4084d1f3..acd1918c74d9 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -213,7 +213,7 @@ merging is handled.
 
 ## Network types {#sec-option-types-network}
 
-Types used in the network library.
+Types provided by the network library.
 
 `types.ipv6AddrStr`
 
