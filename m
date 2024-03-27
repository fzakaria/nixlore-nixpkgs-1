From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/28] Changed _makeIPv4 to _parse to be more descriptive and consistent.
Date: Wed, 27 Mar 2024 04:33:14 +0000
Message-ID: <299409.patch.5ea3344e6713@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/5ea3344e67131872a0f8abfc4b946d73320b7fbb
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/default.nix  | 2 +-
 lib/network/internal.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/lib/network/default.nix b/lib/network/default.nix
index 28715b9029b4..7824e69f89b7 100644
--- a/lib/network/default.nix
+++ b/lib/network/default.nix
@@ -11,6 +11,6 @@ in
         address = lib.elemAt splitCidr 0;
         prefixLength = internal.ipv4._verifyPrefixLength cidr;
       in
-      internal.ipv4._makeIPv4 address prefixLength;
+      internal.ipv4._parse address prefixLength;
   };
 }
diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index 4a811d776135..68eea011570b 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -171,7 +171,7 @@ rec {
       # Example
 
       ```nix
-      _makeIPv4 "192.168.0.1/24"
+      _parse "192.168.0.1/24"
       => {
         address = "192.168.0.1";
         cidr = "192.168.0.1/24";
@@ -183,7 +183,7 @@ rec {
       # Type
 
       ```
-      _makeIPv4 :: String -> IPv4Address
+      _parse :: String -> IPv4Address
       ```
 
       # Arguments
@@ -191,7 +191,7 @@ rec {
       - [address] An IPv4 address.
       - [prefixLength] A prefix length.
     */
-    _makeIPv4 = address: prefixLength: {
+    _parse = address: prefixLength: {
       cidr = concatStringsSep "/" [
         address
         prefixLength
