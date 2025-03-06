From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib/tests: test filterAttrsRecursive example
Date: Thu, 06 Mar 2025 23:45:33 +0000
Message-ID: <387760.patch.e96ad1181a10@nixpkgs.nixlore.dev>
In-Reply-To: <387760@nixpkgs.nixlore.dev>
References: <387760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387760/commits/e96ad1181a10b98d5fd058149729cf64f7a5131c
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 9008c6867ebf..325c7f455e3f 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -49,6 +49,7 @@ let
     extends
     filter
     filterAttrs
+    filterAttrsRecursive
     fix
     fold
     foldAttrs
@@ -1173,6 +1174,18 @@ runTests {
     };
   };
 
+  # code from example
+  testFilterAttrsRecursive = {
+    expr = filterAttrsRecursive (n: v: v != null) {
+      foo = {
+        bar = null;
+      };
+    };
+    expected = {
+      foo = { };
+    };
+  };
+
   # code from example
   testFoldlAttrs = {
     expr = {
