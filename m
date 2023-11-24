From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib/tests/misc.nix: add tests for lib.getAttrs
Date: Fri, 24 Nov 2023 08:05:17 +0000
Message-ID: <269586.patch.82713b556cd6@nixpkgs.nixlore.dev>
In-Reply-To: <269586@nixpkgs.nixlore.dev>
References: <269586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269586/commits/82713b556cd6038c017aa62219641ae73f4fdb37
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 6f1d9039db80..1f0ffd227a35 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -52,6 +52,7 @@ let
     functionArgs
     generators
     genList
+    getAttrs
     getExe
     getExe'
     groupBy
@@ -1854,6 +1855,25 @@ runTests {
     };
   };
 
+  testGetAttrsExample = {
+    expr = [
+      (getAttrs [ "a" "b" ] { a = 1; b = 2; c = 3; })
+    ];
+    expected = [
+      { a = 1; b = 2; }
+    ];
+  };
+
+  testGetAttrsEmptyList = {
+    expr = getAttrs [ ] { a = 1; b = 2; c = 3; };
+    expected = { };
+  };
+
+  testGetAttrsEmpty = {
+    expr = getAttrs [ ] { };
+    expected = { };
+  };
+
   ## Levenshtein distance functions and co.
   testCommonPrefixLengthEmpty = {
     expr = strings.commonPrefixLength "" "hello";
