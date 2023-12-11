From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.attrsets.hasAttrByPath: Document law and laziness, and test it
Date: Mon, 11 Dec 2023 12:26:21 +0000
Message-ID: <273533.patch.cd19e8941c2d@nixpkgs.nixlore.dev>
In-Reply-To: <273533@nixpkgs.nixlore.dev>
References: <273533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273533/commits/cd19e8941c2d71757d4176662fbd72b0c630d582
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7d993b9521aa8a229648a1c33e730df8b630670f)
---
 lib/attrsets.nix   | 7 +++++++
 lib/tests/misc.nix | 5 +++++
 2 files changed, 12 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 798a53646d81..56a685ddcb44 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -43,12 +43,19 @@ rec {
 
   /* Return if an attribute from nested attribute set exists.
 
+     **Laws**:
+      1.  ```nix
+          hasAttrByPath [] x == true
+          ```
+
      Example:
        x = { a = { b = 3; }; }
        hasAttrByPath ["a" "b"] x
        => true
        hasAttrByPath ["z" "z"] x
        => false
+       hasAttrByPath [] (throw "no need")
+       => true
 
     Type:
       hasAttrByPath :: [String] -> AttrSet -> Bool
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index b97f080cca3a..2884e880e13a 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -697,6 +697,11 @@ runTests {
     expected = false;
   };
 
+  testHasAttrByPathNonStrict = {
+    expr = hasAttrByPath [] (throw "do not use");
+    expected = true;
+  };
+
   testLongestValidPathPrefix_empty_empty = {
     expr = attrsets.longestValidPathPrefix [ ] { };
     expected = [ ];
