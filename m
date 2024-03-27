From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/28] Fix network api so the manual renders.
Date: Wed, 27 Mar 2024 04:33:25 +0000
Message-ID: <299409.patch.b871844aa09c@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/b871844aa09ce0f6defd809724cc881624caa569
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/default.nix | 64 ++++++++++++++++++++---------------------
 1 file changed, 31 insertions(+), 33 deletions(-)

diff --git a/lib/network/default.nix b/lib/network/default.nix
index 1bccc0d9ba2a..859fb092d18d 100644
--- a/lib/network/default.nix
+++ b/lib/network/default.nix
@@ -26,37 +26,35 @@ let
   internal = import ./internal.nix { inherit lib; };
 in
 {
-  ipv4 = {
-    /**
-      Creates an `IPv4Address` object from an IPv4 address in CIDR notation as a string.
-
-      # Example
-
-      ```nix
-      fromCidrString "192.168.0.1/24"
-      => {
-        address = "192.168.0.1";
-        cidr = "192.168.0.1/24";
-        prefixLength = "24";
-      }
-      ```
-
-      # Type
-
-      ```
-      fromCidrString :: String -> IPv4Address
-      ```
-
-      # Arguments
-
-      - [cidr] An IPv4 address in CIDR notation.
-    */
-    fromCidrString =
-      cidr:
-      let
-        address = internal.ipv4._verifyAddress cidr;
-        prefixLength = internal.ipv4._verifyPrefixLength cidr;
-      in
-      internal.ipv4._parse address prefixLength;
-  };
+  /**
+    Creates an `IPv4Address` object from an IPv4 address in CIDR notation as a string.
+
+    # Example
+
+    ```nix
+    fromCidrString "192.168.0.1/24"
+    => {
+      address = "192.168.0.1";
+      cidr = "192.168.0.1/24";
+      prefixLength = "24";
+    }
+    ```
+
+    # Type
+
+    ```
+    fromCidrString :: String -> IPv4Address
+    ```
+
+    # Arguments
+
+    - [cidr] An IPv4 address in CIDR notation.
+  */
+  ipv4.fromCidrString =
+    cidr:
+    let
+      address = internal.ipv4._verifyAddress cidr;
+      prefixLength = internal.ipv4._verifyPrefixLength cidr;
+    in
+    internal.ipv4._parse address prefixLength;
 }
