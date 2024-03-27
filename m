From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/28] Added more tests
Date: Wed, 27 Mar 2024 04:33:02 +0000
Message-ID: <299409.patch.4cb8f2d5137f@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/4cb8f2d5137f61b68163a7d2a5475535d842a9ea
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/tests.sh | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/lib/network/tests.sh b/lib/network/tests.sh
index faf1cccd867c..e39fd80567bf 100755
--- a/lib/network/tests.sh
+++ b/lib/network/tests.sh
@@ -40,7 +40,6 @@ prefixExpression='
     };
   in
   with lib;
-  with internal;
   with lib.network;
 '
 
@@ -82,8 +81,13 @@ expectEqual() {
 }
 
 
-# TEMP
+# Test basic cases for ingesting a CIDR string.
 expectEqual '(ipv4.fromCidr "192.168.0.1/24").cidr' '"192.168.0.1/24"'
 expectEqual '(ipv4.fromCidr "192.168.0.1/24").address' '"192.168.0.1"'
 expectEqual '(ipv4.fromCidr "192.168.0.1/24").prefixLength' '"24"'
 expectEqual '(ipv4.fromCidr "192.168.0.1/24").subnetMask' '"255.255.255.0"'
+
+# Test basic cases for encoding IPv4 address.
+expectEqual 'internal.ipv4._encode 0' '"0.0.0.0"'
+expectEqual 'internal.ipv4._encode 4294967295' '"255.255.255.255"'
+expectEqual 'internal.ipv4._encode 3232235521' '"192.168.0.1"'
