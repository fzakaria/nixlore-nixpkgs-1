From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] Fix working in tests.
Date: Wed, 27 Mar 2024 04:33:23 +0000
Message-ID: <299409.patch.ff6f0e22d6d9@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/ff6f0e22d6d9464fe4b88d4315f7dd1101791486
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/tests.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/network/tests.sh b/lib/network/tests.sh
index 9c59dc542be5..79d13886c58c 100755
--- a/lib/network/tests.sh
+++ b/lib/network/tests.sh
@@ -99,7 +99,7 @@ expectFailure() {
 }
 
 
-# Test basic cases for ingesting a CIDR string.
+# Test basic cases for ingesting a CIDR string
 expectEqual '(ipv4.fromCidrString "192.168.0.1/24").cidr' '"192.168.0.1/24"'
 expectEqual '(ipv4.fromCidrString "192.168.0.1/24").address' '"192.168.0.1"'
 expectEqual '(ipv4.fromCidrString "192.168.0.1/24").prefixLength' '"24"'
@@ -112,7 +112,7 @@ expectFailure 'ipv4.fromCidrString "192.168.0/24"' 'lib.network.ipv4: CIDR 192.1
 expectFailure 'ipv4.fromCidrString "192.168.0.256/24"' 'lib.network.ipv4: CIDR 192.168.0.256/24 has an out of bounds octet.'
 expectFailure 'ipv4.fromCidrString "192.168.0.-1/24"' 'lib.network.ipv4: CIDR 192.168.0.-1/24 has an out of bounds octet.'
 
-# Test basic cases for verifying a prefix length.
+# Test cases for bad prefix length
 expectFailure 'ipv4.fromCidrString "192.168.0.1/"' 'lib.network.ipv4: CIDR 192.168.0.1/ has no prefix length.'
 expectFailure 'ipv4.fromCidrString "192.168.0.1/33"' 'lib.network.ipv4: CIDR 192.168.0.1/33 has an out of bounds prefix length, 33.'
 expectFailure 'ipv4.fromCidrString "192.168.0.1/-1"' 'lib.network.ipv4: CIDR 192.168.0.1/-1 has an out of bounds prefix length, -1.'
