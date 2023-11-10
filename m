From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: add fromHexString
Date: Fri, 10 Nov 2023 17:42:05 +0000
Message-ID: <266705.patch.c9b2ebf3f4b6@nixpkgs.nixlore.dev>
In-Reply-To: <266705@nixpkgs.nixlore.dev>
References: <266705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266705/commits/c9b2ebf3f4b6e845d24079d648f130e29be18a3a
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 lib/default.nix    |  2 +-
 lib/tests/misc.nix | 10 ++++++++++
 lib/trivial.nix    | 11 +++++++++++
 3 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index fe737a125e68..3616e7f3e270 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -75,7 +75,7 @@ let
       info showWarnings nixpkgsVersion version isInOldestRelease
       mod compare splitByAndCompare
       functionArgs setFunctionArgs isFunction toFunction
-      toHexString toBaseDigits inPureEvalMode;
+      fromHexString toHexString toBaseDigits inPureEvalMode;
     inherit (self.fixedPoints) fix fix' converge extends composeExtensions
       composeManyExtensions makeExtensible makeExtensibleWithCustomName;
     inherit (self.attrsets) attrByPath hasAttrByPath setAttrByPath
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 0d30e93aafb9..3a98c0794bb5 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -159,6 +159,16 @@ runTests {
     expected = "FA";
   };
 
+  testFromHexStringFirstExample = {
+    expr = fromHexString "FF";
+    expected = 255;
+  };
+
+  testFromHexStringSecondExample = {
+    expr = fromHexString (builtins.hashString "sha256" "test");
+    expected = 9223372036854775807;
+  };
+
   testToBaseDigits = {
     expr = toBaseDigits 2 6;
     expected = [ 1 1 0 ];
diff --git a/lib/trivial.nix b/lib/trivial.nix
index c23fc6070be4..4ac04a911d3e 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -467,6 +467,17 @@ rec {
     then v
     else k: v;
 
+  /* Convert a hexadecimal string to it's integer representation. For example:
+
+    fromHexString "FF" => 255
+
+    fromHexString (builtins.hashString "sha256" "test") => 9223372036854775807
+  */
+  fromHexString = value:
+  let
+    parsed = builtins.fromTOML "v=0x${value}";
+  in parsed.v;
+
   /* Convert the given positive integer to a string of its hexadecimal
      representation. For example:
 
