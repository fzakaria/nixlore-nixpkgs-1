From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib.trivial: add test for nixpkgsStorePathString
Date: Wed, 03 Jan 2024 17:08:14 +0000
Message-ID: <278522.patch.4c934f1d9ea0@nixpkgs.nixlore.dev>
In-Reply-To: <278522@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522/commits/4c934f1d9ea090987911ad2f66efe6427d8b5615
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 3059878ba069..ca438225e7fa 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -174,6 +174,17 @@ runTests {
     expected = { x = false; };
   };
 
+  testNixpkgsStorePathString = {
+    # We expect that in all usages, this string will always have context.
+    #
+    # Although pretty much any version of C++Nix has a builtins.getContext,
+    # some alternate Nix implementations do not, and thus this test is
+    # meaningless for them (since they simply scan strings for store paths); it
+    # is thus bypassed in such cases.
+    expr = (builtins ? getContext) -> builtins.getContext trivial.nixpkgsStorePathString != { };
+    expected = true;
+  };
+
 # STRINGS
 
   testConcatMapStrings = {
