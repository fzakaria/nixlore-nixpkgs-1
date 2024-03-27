From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/28] Started the design document for the network library. Added the first exposed function that creates IPv4Address structures from CIDR strings. Added basic tests to check the exposed function.
Date: Wed, 27 Mar 2024 04:32:58 +0000
Message-ID: <299409.patch.ad9df7e5d7cc@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/ad9df7e5d7cc11b983d3848e35fb612f473689fb
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix          |  3 ++
 lib/network/README.md    | 24 +++++++++++
 lib/network/default.nix  | 12 ++++++
 lib/network/internal.nix | 51 +++++++++++++++++++++++
 lib/network/tests.sh     | 89 ++++++++++++++++++++++++++++++++++++++++
 5 files changed, 179 insertions(+)
 create mode 100644 lib/network/README.md
 create mode 100644 lib/network/default.nix
 create mode 100644 lib/network/internal.nix
 create mode 100755 lib/network/tests.sh

diff --git a/lib/default.nix b/lib/default.nix
index 668c29640f9f..22d902761824 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -64,6 +64,9 @@ let
     # linux kernel configuration
     kernel = callLibs ./kernel.nix;
 
+    # network
+    network = callLibs ./network;
+
     inherit (builtins) add addErrorContext attrNames concatLists
       deepSeq elem elemAt filter genericClosure genList getAttr
       hasAttr head isAttrs isBool isInt isList isPath isString length
diff --git a/lib/network/README.md b/lib/network/README.md
new file mode 100644
index 000000000000..6f239caf07a0
--- /dev/null
+++ b/lib/network/README.md
@@ -0,0 +1,24 @@
+# Network library
+
+This is the internal contributor documentation.
+
+## Goals
+
+The main goal of the network library is to provide utility functions for IPv4 and IPv6 conversions.
+It should have the following properties.
+
+- Easy: The functions should have obvious semantics.
+- Safe: Throw early and helpful errors when mistakes are detected.
+- Lazy: Only compute values when necessary.
+
+## Design descisions
+
+## Tests
+
+Tests are declared in the `tests` directory.
+
+## Other implementations and references
+
+- [Haskell](https://hackage.haskell.org/package/ip)
+- [Python](https://docs.python.org/3/library/ipaddress.html)
+- [Rust](https://doc.rust-lang.org/std/net/enum.IpAddr.html)
diff --git a/lib/network/default.nix b/lib/network/default.nix
new file mode 100644
index 000000000000..4b9d9d127980
--- /dev/null
+++ b/lib/network/default.nix
@@ -0,0 +1,12 @@
+{lib}: let
+  internal = import ./internal.nix {inherit lib;};
+in {
+  ipv4 = {
+    fromCidr = cidr: let
+      splitCidr = lib.splitString "/" cidr;
+      address = lib.elemAt splitCidr 0;
+      prefixLength = internal.ipv4._verifyPrefixLength splitCidr;
+    in
+      internal.ipv4._makeIPv4 address prefixLength;
+  };
+}
diff --git a/lib/network/internal.nix b/lib/network/internal.nix
new file mode 100644
index 000000000000..1289de2b3813
--- /dev/null
+++ b/lib/network/internal.nix
@@ -0,0 +1,51 @@
+{lib}: {
+  ipv4 = rec {
+    _prefixToSubnetMask = prefix: let
+      prefix' = lib.toInt prefix;
+      numOctets = 4;
+      octetBits = 8;
+      octetMin = 0;
+      octetMax = 255;
+      # How many initial parts of the mask are full (=255)
+      fullParts = prefix' / octetBits;
+    in
+      lib.concatMapStringsSep
+      "."
+      builtins.toString
+      (
+        lib.genList (
+          idx:
+          # Fill up initial full parts
+            if idx < fullParts
+            then octetMax
+            # If we're above the first non-full part, fill with 0
+            else if fullParts < idx
+            then octetMin
+            # First non-full part generation
+            else _genPartialMask (lib.mod prefix' octetBits)
+        )
+        numOctets
+      );
+
+    _genPartialMask = n:
+      if n == 0
+      then 0
+      else _genPartialMask (n - 1) / 2 + 128;
+
+    _verifyPrefixLength = splitCidr:
+      if (builtins.length splitCidr) == 1
+      then "32"
+      else if (builtins.length splitCidr) == 2
+      then
+        if lib.elemAt splitCidr 1 == ""
+        then throw "no empty prefix"
+        else lib.elemAt splitCidr 1
+      else throw "bad stuff happened";
+
+    _makeIPv4 = address: prefixLength: {
+      cidr = lib.concatStringsSep "/" [address prefixLength];
+      inherit address prefixLength;
+      subnetMask = _prefixToSubnetMask prefixLength;
+    };
+  };
+}
diff --git a/lib/network/tests.sh b/lib/network/tests.sh
new file mode 100755
index 000000000000..faf1cccd867c
--- /dev/null
+++ b/lib/network/tests.sh
@@ -0,0 +1,89 @@
+#!/usr/bin/env bash
+
+# Tests lib.network
+# Run:
+# [nixpkgs]$ lib/network/tests.sh
+
+set -euo pipefail
+
+
+die() {
+    # The second to last entry contains the line number of the top-level caller
+    lineIndex=$(( ${#BASH_LINENO[@]} - 2 ))
+    echo >&2 -e "test case at ${BASH_SOURCE[0]}:${BASH_LINENO[$lineIndex]} failed:" "$@"
+    exit 1
+}
+
+
+if test -n "${TEST_LIB:-}"; then
+    NIX_PATH=nixpkgs="$(dirname "$TEST_LIB")"
+else
+    NIX_PATH=nixpkgs="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.."; pwd)"
+fi
+export NIX_PATH
+
+
+tmp="$(mktemp -d)"
+clean_up() {
+    rm -rf "$tmp"
+}
+trap clean_up EXIT SIGINT SIGTERM
+work="$tmp/work"
+mkdir "$work"
+cd "$work"
+
+prefixExpression='
+  let
+    lib = import <nixpkgs/lib>;
+    internal = import <nixpkgs/lib/network/internal.nix> {
+      inherit lib;
+    };
+  in
+  with lib;
+  with internal;
+  with lib.network;
+'
+
+# Check that two nix expression successfully evaluate to the same value.
+# The expressions have `lib.fileset` in scope.
+# Usage: expectEqual NIX NIX
+expectEqual() {
+    local actualExpr=$1
+    local expectedExpr=$2
+    if actualResult=$(nix-instantiate --eval --strict --show-trace 2>"$tmp"/actualStderr \
+        --expr "$prefixExpression ($actualExpr)"); then
+        actualExitCode=$?
+    else
+        actualExitCode=$?
+    fi
+    actualStderr=$(< "$tmp"/actualStderr)
+
+    if expectedResult=$(nix-instantiate --eval --strict --show-trace 2>"$tmp"/expectedStderr \
+        --expr "$prefixExpression ($expectedExpr)"); then
+        expectedExitCode=$?
+    else
+        expectedExitCode=$?
+    fi
+    expectedStderr=$(< "$tmp"/expectedStderr)
+
+    if [[ "$actualExitCode" != "$expectedExitCode" ]]; then
+        echo "$actualStderr" >&2
+        echo "$actualResult" >&2
+        die "$actualExpr should have exited with $expectedExitCode, but it exited with $actualExitCode"
+    fi
+
+    if [[ "$actualResult" != "$expectedResult" ]]; then
+        die "$actualExpr should have evaluated to $expectedExpr:\n$expectedResult\n\nbut it evaluated to\n$actualResult"
+    fi
+
+    if [[ "$actualStderr" != "$expectedStderr" ]]; then
+        die "$actualExpr should have had this on stderr:\n$expectedStderr\n\nbut it was\n$actualStderr"
+    fi
+}
+
+
+# TEMP
+expectEqual '(ipv4.fromCidr "192.168.0.1/24").cidr' '"192.168.0.1/24"'
+expectEqual '(ipv4.fromCidr "192.168.0.1/24").address' '"192.168.0.1"'
+expectEqual '(ipv4.fromCidr "192.168.0.1/24").prefixLength' '"24"'
+expectEqual '(ipv4.fromCidr "192.168.0.1/24").subnetMask' '"255.255.255.0"'
