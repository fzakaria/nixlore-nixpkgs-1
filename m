From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] add test for false condition
Date: Wed, 31 Jul 2024 22:10:54 +0000
Message-ID: <331384.patch.9e92dbb5f0da@nixpkgs.nixlore.dev>
In-Reply-To: <331384@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384/commits/9e92dbb5f0daec7e42df45603addff9ecbc19240
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 47 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index b1c57832f7a4..e50fea9b41a9 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2569,4 +2569,51 @@ runTests {
       ];
     };
   };
+
+  testMapDataRecursiveCondTraverseSome = {
+    expr =
+      let
+        attr = {
+          x = { cont = true; x = 0; };
+          y = { cont = false; y = 1; };
+          z = [ { cont = false; z1 = 0; }
+                { cont = true; z2 = 1; } ];
+        };
+      in
+        mapDataRecursiveCond (path: x: if x ? cont then x.cont else true) (path: x: path) (
+          attr
+          // { nestedAttr = attr; }
+          // { nestedList = [ attr attr ]; }
+        );
+    expected = {
+      x = { cont = [ "x" "cont" ]; x = [ "x" "x" ]; };
+      y = [ "y" ];
+      z = [ [ "z" 0 ]
+            { cont = [ "z" 1 "cont" ];
+              z2 = [ "z" 1 "z2" ]; } ];
+      nestedAttr = {
+        x = { cont = [ "nestedAttr" "x" "cont" ]; x = [ "nestedAttr" "x" "x" ]; };
+        y = [ "nestedAttr" "y" ];
+        z = [ [ "nestedAttr" "z" 0 ]
+              { cont = [ "nestedAttr" "z" 1 "cont" ];
+                z2 = [ "nestedAttr" "z" 1 "z2" ]; } ];
+      };
+      nestedList = [
+        {
+          x = { cont = [ "nestedList" 0 "x" "cont" ]; x = [ "nestedList" 0 "x" "x" ]; };
+          y = [ "nestedList" 0 "y" ];
+          z = [ [ "nestedList" 0 "z" 0 ]
+                { cont = [ "nestedList" 0 "z" 1 "cont" ];
+                  z2 = [ "nestedList" 0 "z" 1 "z2" ]; } ];
+        }
+        {
+          x = { cont = [ "nestedList" 1 "x" "cont" ]; x = [ "nestedList" 1 "x" "x" ]; };
+          y = [ "nestedList" 1 "y" ];
+          z = [ [ "nestedList" 1 "z" 0 ]
+                { cont = [ "nestedList" 1 "z" 1 "cont" ];
+                  z2 = [ "nestedList" 1 "z" 1 "z2" ]; } ];
+        }
+      ];
+    };
+  };
 }
