From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/tests/misc: Test lib.drop
Date: Mon, 13 Jan 2025 22:35:43 +0000
Message-ID: <373580.patch.fa9b53bb6a16@nixpkgs.nixlore.dev>
In-Reply-To: <373580@nixpkgs.nixlore.dev>
References: <373580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373580/commits/fa9b53bb6a166bb86620efd9bcba930040e4c6ae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c96e90782541f68f98aacc602181c457796b406d)
---
 lib/tests/misc.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 72b3d630b8da..f878a0a240a4 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -848,6 +848,18 @@ runTests {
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
