From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/28] Added documentation for the function that makes IPv4Address attrsets from an address and prefix length.
Date: Wed, 27 Mar 2024 04:33:08 +0000
Message-ID: <299409.patch.f5ab94e30215@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/f5ab94e3021569e35324b27cdb0995bf7dc8c088
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/internal.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index ae54a7899a6e..4a811d776135 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -165,6 +165,32 @@ rec {
         else
           afterSlash;
 
+    /**
+      Given an IP address and prefix length, creates an attribute set of network parameters.
+
+      # Example
+
+      ```nix
+      _makeIPv4 "192.168.0.1/24"
+      => {
+        address = "192.168.0.1";
+        cidr = "192.168.0.1/24";
+        prefixLength = "24";
+        subnetMask = "255.255.255.0";
+      }
+      ```
+
+      # Type
+
+      ```
+      _makeIPv4 :: String -> IPv4Address
+      ```
+
+      # Arguments
+
+      - [address] An IPv4 address.
+      - [prefixLength] A prefix length.
+    */
     _makeIPv4 = address: prefixLength: {
       cidr = concatStringsSep "/" [
         address
