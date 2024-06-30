From: "Timothy DeHerrera" <tim@nrdxp.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib: add `filterMap`
Date: Sun, 30 Jun 2024 09:21:11 +0000
Message-ID: <323549.patch.f7f994ca03f8@nixpkgs.nixlore.dev>
In-Reply-To: <323549@nixpkgs.nixlore.dev>
References: <323549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323549/commits/f7f994ca03f8a642605b75ee58ff2337125d5662
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix |  2 +-
 lib/lists.nix   | 39 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 9c6f886c9ee4..444f8185b22c 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -88,7 +88,7 @@ let
       recurseIntoAttrs dontRecurseIntoAttrs cartesianProduct cartesianProductOfSets
       mapCartesianProduct updateManyAttrsByPath listToAttrs hasAttr getAttr isAttrs intersectAttrs removeAttrs;
     inherit (self.lists) singleton forEach map foldr fold foldl foldl' imap0 imap1
-      filter ifilter0 concatMap flatten remove findSingle findFirst any all count
+      filter ifilter0 concatMap filterMap flatten remove findSingle findFirst any all count
       optional optionals toList range replicate partition zipListsWith zipLists
       reverseList listDfs toposort sort sortOn naturalSort compareLists take
       drop sublist last init crossLists unique allUnique intersectLists
diff --git a/lib/lists.nix b/lib/lists.nix
index ca436d7a9c94..f00c99293415 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -403,6 +403,45 @@ rec {
   */
   concatMap = builtins.concatMap;
 
+  /**
+    Map, removing null values.
+
+    # Type
+
+    ```
+    filterMap :: (a -> (null | b)) -> [a] -> [b]
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.lists.filterMap` usage example
+
+    ```nix
+    let f = x:
+      if "udp" == x.proto
+      then x.port
+      else null;
+    in filterMap f [
+      {
+        dns.proto  = "udp";
+        dns.port  = 53;
+      }
+      {
+        http.proto = "tcp";
+        http.port = 80;
+      }
+    ]
+    => [ 53 ]
+    ```
+
+    :::
+  */
+  filterMap = f:
+    let g = acc: x:
+      let y = f x;
+      in if y == null then acc else [y] ++ acc;
+    in builtins.foldl' g [];
+
   /**
     Flatten the argument into a single list; that is, nested lists are
     spliced into the top-level lists.
