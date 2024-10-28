From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: lib/textClosures
Date: Mon, 28 Oct 2024 12:07:08 +0000
Message-ID: <351872.patch.8a4962e05d44@nixpkgs.nixlore.dev>
In-Reply-To: <351872@nixpkgs.nixlore.dev>
References: <351872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351872/commits/8a4962e05d445e57de19430079045ce1ff92ebf3
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings-with-deps.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/lib/strings-with-deps.nix b/lib/strings-with-deps.nix
index 7b88b018da57..83e949ea0b28 100644
--- a/lib/strings-with-deps.nix
+++ b/lib/strings-with-deps.nix
@@ -46,18 +46,29 @@ let
     concatStringsSep
     head
     isAttrs
-    listToAttrs
     tail
     ;
 in
 rec {
 
-  /* !!! The interface of this function is kind of messed up, since
-     it's way too overloaded and almost but not quite computes a
-     topological sort of the depstrings. */
-
+  /**
+    :::{.note}
+    If you are the maintainer or user of this function.
+    Please document it. Or remove in case it is unused.
+    :::
+
+    :::{.note}
+    The interface of this function is kind of messed up, since
+    it's way too overloaded and almost but not quite computes a
+    topological sort of the depstrings.
+    :::
+  */
   textClosureList = predefined: arg:
     let
+      # Types are:
+      #
+      # Todo :: [ String | { deps :: Todo; text :: string; } ]
+      # f :: { ... } -> Todo -> { result :: [ String ]; done :: { ... }  }
       f = done: todo:
         if todo == [] then {result = []; inherit done;}
         else
@@ -69,7 +80,7 @@ rec {
                  done = y.done;
                }
           else if done ? ${entry} then f done (tail todo)
-          else f (done // listToAttrs [{name = entry; value = 1;}]) ([predefined.${entry}] ++ tail todo);
+          else f (done // { ${entry} = 1; }) ([predefined.${entry}] ++ tail todo);
     in (f {} arg).result;
 
   textClosureMap = f: predefined: names:
