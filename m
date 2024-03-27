From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/28] Added documentation for the function that converts a prefix length to a subnet mask and added tests.
Date: Wed, 27 Mar 2024 04:33:07 +0000
Message-ID: <299409.patch.5898ff8ca279@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/5898ff8ca2794f003c4847bc2b1b26be3b01a26a
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/internal.nix | 19 +++++++++++++++++++
 lib/network/tests.sh     |  3 +++
 2 files changed, 22 insertions(+)

diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index 011ec4a0641f..ae54a7899a6e 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -52,6 +52,25 @@ rec {
   };
 
   ipv4 = rec {
+    /**
+      Given a prefix length, returns the equivalent subnet mask.
+
+      # Example
+
+      ```nix
+      _prefixToSubnetMask "24"
+      => "255.255.255.0"
+      ```
+
+      # Type
+
+      ```
+      _prefixToSubnetMask :: String -> String
+
+      # Arguments
+
+      - [prefixLength] A prefix length
+    */
     _prefixToSubnetMask =
       prefixLength:
       let
diff --git a/lib/network/tests.sh b/lib/network/tests.sh
index 06901a11b77b..2da3ffbfea29 100755
--- a/lib/network/tests.sh
+++ b/lib/network/tests.sh
@@ -124,3 +124,6 @@ expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/"' 'lib.network.ip
 expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/33"' 'lib.network.ipv4: Got a CIDR with out of bounds prefix length, 33.'
 expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/-1"' 'lib.network.ipv4: Got a CIDR with out of bounds prefix length, -1.'
 expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/24/bad"' 'lib.network.ipv4: Could not verify prefix length.'
+
+# Test prefix length to subnet mask conversion.
+expectEqual 'internal.ipv4._prefixToSubnetMask "24"' '"255.255.255.0"'
