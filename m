From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/28] Reworked the logic of the function that verifies the prefix length from a CIDR and added more tests.
Date: Wed, 27 Mar 2024 04:33:06 +0000
Message-ID: <299409.patch.de10daa9a21e@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/de10daa9a21e0ca735e4a1e2abf901f1f8977a52
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/internal.nix | 17 +++++++++++------
 lib/network/tests.sh     |  6 ++++--
 2 files changed, 15 insertions(+), 8 deletions(-)

diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index dac680c6a219..011ec4a0641f 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -133,13 +133,18 @@ rec {
       in
       if (builtins.length splitCidr) == 1 then
         "32"
-      else if (builtins.length splitCidr) == 2 then
-        if elemAt splitCidr 1 == "" then
-          throw "lib.network: Got a CIDR with no prefix length."
-        else
-          elemAt splitCidr 1
+      else if (builtins.length splitCidr) > 2 then
+        throw "lib.network.ipv4: Could not verify prefix length."
       else
-        throw "lib.network: Could not verify prefix length.";
+        let
+          afterSlash = elemAt splitCidr 1;
+        in
+        if afterSlash == "" then
+          throw "lib.network.ipv4: Got a CIDR with no prefix length."
+        else if toInt afterSlash > 32 || toInt afterSlash < 0 then
+          throw "lib.network.ipv4: Got a CIDR with out of bounds prefix length, ${afterSlash}."
+        else
+          afterSlash;
 
     _makeIPv4 = address: prefixLength: {
       cidr = concatStringsSep "/" [
diff --git a/lib/network/tests.sh b/lib/network/tests.sh
index 7912d9517099..06901a11b77b 100755
--- a/lib/network/tests.sh
+++ b/lib/network/tests.sh
@@ -120,5 +120,7 @@ expectFailure 'internal.ipv4._encode (-1)' 'lib.network.ipv4._encode: -[[:digit:
 # Test basic cases for verifying a prefix length.
 expectEqual 'internal.ipv4._verifyPrefixLength "192.168.0.1/24"' '"24"'
 expectEqual 'internal.ipv4._verifyPrefixLength "192.168.0.1"' '"32"'
-expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/"' 'lib.network: Got a CIDR with no prefix length.'
-expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/24/bad"' 'lib.network: Could not verify prefix length.'
+expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/"' 'lib.network.ipv4: Got a CIDR with no prefix length.'
+expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/33"' 'lib.network.ipv4: Got a CIDR with out of bounds prefix length, 33.'
+expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/-1"' 'lib.network.ipv4: Got a CIDR with out of bounds prefix length, -1.'
+expectFailure 'internal.ipv4._verifyPrefixLength "192.168.0.1/24/bad"' 'lib.network.ipv4: Could not verify prefix length.'
