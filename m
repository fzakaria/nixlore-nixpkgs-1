From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/tests: Add test for genAttrs
Date: Sun, 26 Nov 2023 12:25:13 +0000
Message-ID: <270127.patch.fe22f3f45f43@nixpkgs.nixlore.dev>
In-Reply-To: <270127@nixpkgs.nixlore.dev>
References: <270127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270127/commits/fe22f3f45f431de636c887d0e114eca3a7fc63c2
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 06cb5e763e2c..137f06c4e7d3 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -785,6 +785,10 @@ runTests {
     };
   };
 
+  testGenAttrs = {
+    expr = attrsets.genAttrs [ "foo" "bar" ] (name: "${name}123");
+    expected = { foo = "foo123"; bar = "bar123"; };
+  };
 
   testMergeAttrsListExample1 = {
     expr = attrsets.mergeAttrsList [ { a = 0; b = 1; } { c = 2; d = 3; } ];
