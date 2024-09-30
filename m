From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/tests: test `getAttrs`
Date: Mon, 30 Sep 2024 15:51:37 +0000
Message-ID: <345535.patch.d243c48b1412@nixpkgs.nixlore.dev>
In-Reply-To: <345535@nixpkgs.nixlore.dev>
References: <345535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345535/commits/d243c48b1412e86bb1589b6064ba8d4638129ca7
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 116d86cdfb3f..17617171bec1 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -57,6 +57,7 @@ let
     functionArgs
     generators
     genList
+    getAttrs
     getExe
     getExe'
     getLicenseFromSpdxIdOr
@@ -2094,6 +2095,18 @@ runTests {
     };
   };
 
+  testGetAttrs = {
+    expr = getAttrs [ "a" "b" "nonexistent" ] {
+      a = 1;
+      b = true;
+      c = "hello";
+    };
+    expected = {
+      a = 1;
+      b = true;
+    };
+  };
+
   ## Levenshtein distance functions and co.
   testCommonPrefixLengthEmpty = {
     expr = strings.commonPrefixLength "" "hello";
