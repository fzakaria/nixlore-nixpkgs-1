From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/28] Move the documentation of the IPv4Address attrset from the readme to the default.nix file.
Date: Wed, 27 Mar 2024 04:33:18 +0000
Message-ID: <299409.patch.24c77dad358c@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/24c77dad358cda06a18a3b5fc2a2d60f7a379b4a
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/README.md   | 11 -----------
 lib/network/default.nix | 23 +++++++++++++++++++++++
 2 files changed, 23 insertions(+), 11 deletions(-)

diff --git a/lib/network/README.md b/lib/network/README.md
index ca6c93cf3f16..681a4d3a3f35 100644
--- a/lib/network/README.md
+++ b/lib/network/README.md
@@ -15,17 +15,6 @@ It should have the following properties.
 
 Tests are declared in `tests.sh`.
 
-## Internal Representation
-
-`IPv4Address`
-
-An attribute set with these values:
-
-- `cidr`: A CIDR.
-- `address`: An IP address.
-- `prefixLength`: A prefix length.
-- `subnetMask`: A subnet mask.
-
 ## Other implementations and references
 
 - [Haskell](https://hackage.haskell.org/package/ip)
diff --git a/lib/network/default.nix b/lib/network/default.nix
index a5f9c4457b1a..a0f22b048a80 100644
--- a/lib/network/default.nix
+++ b/lib/network/default.nix
@@ -1,3 +1,26 @@
+/*
+  <!-- This anchor is here for backwards compatibity -->
+  []{#sec-network}
+
+  The `lib.network` library allows you to work with IPv4 addresses in CIDR notation.
+
+  ## IPv4 {#sec-network-ipv4}
+
+  ### Structure {#sec-network-ipv4-structure}
+
+  The `lib.network.ipv4` library provides ingestion functions the create an `IPv4Address` object.
+  This is an attribute set with these values:
+
+  - `cidr`: A CIDR.
+  - `address`: An IP address.
+  - `prefixLength`: A prefix length.
+  - `subnetMask`: A subnet mask.
+
+  - [`lib.network.ipv4.fromCidrString`](#function-library-lib.network.ipv4.fromCidrString):
+
+  Creates an `IPv4Address` object from an IPv4 address in CIDR notation as a string.
+*/
+
 { lib }:
 let
   internal = import ./internal.nix { inherit lib; };
