From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/28] Add doc comment for ipv4.fromCidrString
Date: Wed, 27 Mar 2024 04:33:19 +0000
Message-ID: <299409.patch.f28ca5a56dca@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/f28ca5a56dcab1a8c44180b31d0f97793694502a
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/default.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/lib/network/default.nix b/lib/network/default.nix
index a0f22b048a80..1bccc0d9ba2a 100644
--- a/lib/network/default.nix
+++ b/lib/network/default.nix
@@ -27,6 +27,30 @@ let
 in
 {
   ipv4 = {
+    /**
+      Creates an `IPv4Address` object from an IPv4 address in CIDR notation as a string.
+
+      # Example
+
+      ```nix
+      fromCidrString "192.168.0.1/24"
+      => {
+        address = "192.168.0.1";
+        cidr = "192.168.0.1/24";
+        prefixLength = "24";
+      }
+      ```
+
+      # Type
+
+      ```
+      fromCidrString :: String -> IPv4Address
+      ```
+
+      # Arguments
+
+      - [cidr] An IPv4 address in CIDR notation.
+    */
     fromCidrString =
       cidr:
       let
