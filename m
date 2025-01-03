From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/tests/misc: Test lib.drop
Date: Fri, 03 Jan 2025 11:09:32 +0000
Message-ID: <370558.patch.c96e90782541@nixpkgs.nixlore.dev>
In-Reply-To: <370558@nixpkgs.nixlore.dev>
References: <370558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370558/commits/c96e90782541f68f98aacc602181c457796b406d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index f0c4b6f2c5e1..330891f31223 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -854,6 +854,18 @@ runTests {
     ([ 1 2 3 ] == (take 4 [  1 2 3 ]))
   ];
 
+  testDrop = let inherit (lib) drop; in testAllTrue [
+    # list index -1 is out of bounds
+    # ([ 1 2 3 ] == (drop (-1) [  1 2 3 ]))
+    (drop 0 [ 1 2 3 ] == [ 1 2 3 ])
+    (drop 1 [ 1 2 3 ] == [ 2 3 ])
+    (drop 2 [ 1 2 3 ] == [ 3 ])
+    (drop 3 [ 1 2 3 ] == [ ])
+    (drop 4 [ 1 2 3 ] == [ ])
+    (drop 0 [ ] == [ ])
+    (drop 1 [ ] == [ ])
+  ];
+
   testListHasPrefixExample1 = {
     expr = lists.hasPrefix [ 1 2 ] [ 1 2 3 4 ];
     expected = true;
