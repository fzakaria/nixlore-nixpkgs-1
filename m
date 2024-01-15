From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/tests/misc: Test extendDerivation (basic)
Date: Mon, 15 Jan 2024 15:57:18 +0000
Message-ID: <281161.patch.187270f91b7b@nixpkgs.nixlore.dev>
In-Reply-To: <281161@nixpkgs.nixlore.dev>
References: <281161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281161/commits/187270f91b7b39f499f7bb7f3190809e3b0840a3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 3059878ba069..9e11e18c6ce1 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -55,6 +55,41 @@ runTests {
     expected = { a = false; b = false; c = true; };
   };
 
+  testExtendDerivationSimple = {
+    expr =
+      let actual = extendDerivation
+            # assertion condition: all good
+            true
+            # "passthru"
+            { tests = { nixos.foo = { }; }; }
+            # result of derivation or mkDerivation
+            (fix (d: {
+              type = "derivation";
+              drvPath = "/foo/bar.drv";
+              outPath = "/foo/bar";
+              out = d;
+              all = [ d ];
+              outputName = "out";
+            }));
+      in
+        {
+          inherit (actual) type drvPath outPath derivation;
+          # TODO test more attrs
+          out_derivation = actual.out.derivation;
+          all_derivation = (head actual.all).derivation;
+        };
+    expected = rec {
+      type = "derivation";
+      drvPath = "/foo/bar.drv";
+      outPath = "/foo/bar";
+      derivation = {
+        path = "/foo/bar.drv";
+      };
+      out_derivation = derivation;
+      all_derivation = derivation;
+    };
+  };
+
 # TRIVIAL
 
   testId = {
