From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] Documented the function that verifies valid prefix length and added tests.
Date: Wed, 27 Mar 2024 04:33:05 +0000
Message-ID: <299409.patch.ee3d0f89e976@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/ee3d0f89e97664dd6323bb8c006e5019af8b8a6f
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/default.nix  |  2 +-
 lib/network/internal.nix | 34 +++++++++++++++++++++++++++++++++-
 lib/network/tests.sh     |  6 ++++++
 3 files changed, 40 insertions(+), 2 deletions(-)

diff --git a/lib/network/default.nix b/lib/network/default.nix
index 6c702a59998b..4e9d5815bce4 100644
--- a/lib/network/default.nix
+++ b/lib/network/default.nix
@@ -9,7 +9,7 @@ in
       let
         splitCidr = lib.splitString "/" cidr;
         address = lib.elemAt splitCidr 0;
-        prefixLength = internal.ipv4._verifyPrefixLength splitCidr;
+        prefixLength = internal.ipv4._verifyPrefixLength cidr;
       in
       internal.ipv4._makeIPv4 address prefixLength;
   };
diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index 39344d7e2299..dac680c6a219 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -97,8 +97,40 @@ rec {
           map (x: toString (mod (num / x) 256)) (reverseList (genList (x: common.pow 2 (x * 8)) 4))
         );
 
+    /**
+      Extracts a prefix length from a CIDR and verifies it is valid.
+
+      If an IP address is given without a CIDR, then a prefix length of 32 is returned.
+
+      # Example
+
+      ```nix
+      _verifyPrefixLength "192.168.0.1/24"
+      => 24
+      _verifyPrefixLength "192.168.0.1"
+      => 32
+      ```
+
+      # Type
+
+      ```
+      _verifyPrefixLength :: String => String
+      ```
+
+      # Arguments
+
+      - [cidr] An IPv4 CIDR.
+
+      # Throws
+
+      - If a CIDR was given with a slash but no prefix length following.
+      - If there were multiple slashes in the CIDR.
+    */
     _verifyPrefixLength =
-      splitCidr:
+      cidr:
+      let
+        splitCidr = lib.splitString "/" cidr;
+      in
       if (builtins.length splitCidr) == 1 then
         "32"
       else if (builtins.length splitCidr) == 2 then
diff --git a/lib/network/tests.sh b/lib/network/tests.sh
index 775297b21cb6..7912d9517099 100755
--- a/lib/network/tests.sh
+++ b/lib/network/tests.sh
@@ -116,3 +116,9 @@ expectEqual 'internal.ipv4._encode 4294967295' '"255.255.255.255"'
 expectEqual 'internal.ipv4._encode 3232235521' '"192.168.0.1"'
 expectFailure 'internal.ipv4._encode 4294967296' 'lib.network.ipv4._encode: [[:digit:]]+ is too large to encode into an IPv4 address.'
 expectFailure 'internal.ipv4._encode (-1)' 'lib.network.ipv4._encode: -[[:digit:]]+ cannot be encoded into an IPv4 address.'
+
+# Test basic cases for verifying a prefix length.
+expectEqual 'internal.ipv4._verifyPrefixLength "192.168.0.1/24"' '"24"'
+expectEqual 'internal.ipv4._verifyPrefixLength "192.168.0.1"' '"32"'
+expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/"' 'lib.network: Got a CIDR with no prefix length.'
+expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/24/bad"' 'lib.network: Could not verify prefix length.'
