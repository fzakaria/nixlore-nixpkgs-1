From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib/attrsets: make getFirstOutput support strings
Date: Sun, 25 May 2025 12:27:25 +0000
Message-ID: <410779.patch.0101a86ecdd1@nixpkgs.nixlore.dev>
In-Reply-To: <410779@nixpkgs.nixlore.dev>
References: <410779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410779/commits/0101a86ecdd1b8c9847bd3d2062f20b51a088b95
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix   |  3 ++-
 lib/tests/misc.nix | 10 ++++++++++
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index fc6bf84415b8..3842ad2cd348 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -28,6 +28,7 @@ let
     groupBy
     take
     foldl
+    optionals
     ;
 in
 
@@ -1780,7 +1781,7 @@ rec {
   getFirstOutput =
     candidates: pkg:
     let
-      outputs = builtins.filter (name: hasAttr name pkg) candidates;
+      outputs = optionals (isAttrs pkg) (builtins.filter (name: hasAttr name pkg) candidates);
       output = builtins.head outputs;
     in
     if pkg.outputSpecified or false || outputs == [ ] then pkg else pkg.${output};
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index c319512d0813..17aff1bc456c 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2056,6 +2056,16 @@ runTests {
     expected = basicTestDerivation.second;
   };
 
+  testGetFirstOutputWithPath = {
+    expr = getFirstOutput [ "out" "first" ] ./misc.nix;
+    expected = ./misc.nix;
+  };
+
+  testGetFirstOutputWithString = {
+    expr = getFirstOutput [ "out" "first" ] "./misc.nix";
+    expected = "./misc.nix";
+  };
+
   testMergeAttrsListExample1 = {
     expr = attrsets.mergeAttrsList [
       {
