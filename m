From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/28] Changed function name that ingests a cidr and converts it to an IPv4Address attrset. Specifying that it takes a string allows for other ingestion methods in the future.
Date: Wed, 27 Mar 2024 04:33:10 +0000
Message-ID: <299409.patch.0e3651b1ca29@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/0e3651b1ca290004facb2e8dbd466a96d09f0dfd
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/default.nix | 2 +-
 lib/network/tests.sh    | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/lib/network/default.nix b/lib/network/default.nix
index 4e9d5815bce4..28715b9029b4 100644
--- a/lib/network/default.nix
+++ b/lib/network/default.nix
@@ -4,7 +4,7 @@ let
 in
 {
   ipv4 = {
-    fromCidr =
+    fromCidrString =
       cidr:
       let
         splitCidr = lib.splitString "/" cidr;
diff --git a/lib/network/tests.sh b/lib/network/tests.sh
index 2da3ffbfea29..3382d8edabfa 100755
--- a/lib/network/tests.sh
+++ b/lib/network/tests.sh
@@ -100,10 +100,10 @@ expectFailure() {
 
 
 # Test basic cases for ingesting a CIDR string.
-expectEqual '(ipv4.fromCidr "192.168.0.1/24").cidr' '"192.168.0.1/24"'
-expectEqual '(ipv4.fromCidr "192.168.0.1/24").address' '"192.168.0.1"'
-expectEqual '(ipv4.fromCidr "192.168.0.1/24").prefixLength' '"24"'
-expectEqual '(ipv4.fromCidr "192.168.0.1/24").subnetMask' '"255.255.255.0"'
+expectEqual '(ipv4.fromCidrString "192.168.0.1/24").cidr' '"192.168.0.1/24"'
+expectEqual '(ipv4.fromCidrString "192.168.0.1/24").address' '"192.168.0.1"'
+expectEqual '(ipv4.fromCidrString "192.168.0.1/24").prefixLength' '"24"'
+expectEqual '(ipv4.fromCidrString "192.168.0.1/24").subnetMask' '"255.255.255.0"'
 
 # Test pow function
 expectEqual 'internal.common.pow 2 0' '1'
