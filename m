From: "0x5a4" <54070204+0x5a4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.trivial: add neq function
Date: Sat, 28 Dec 2024 00:16:04 +0000
Message-ID: <368678.patch.892ab8ee3ccd@nixpkgs.nixlore.dev>
In-Reply-To: <368678@nixpkgs.nixlore.dev>
References: <368678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368678/commits/892ab8ee3ccdf9983c3d6a7d5ad81134a207c087
X-GitHub-Login: einetuer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/default.nix |  2 +-
 lib/trivial.nix | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 4345c48f3bc4..abd853a0c83a 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -77,7 +77,7 @@ let
       mod compare splitByAndCompare seq deepSeq lessThan add sub
       functionArgs setFunctionArgs isFunction toFunction mirrorFunctionArgs
       fromHexString toHexString toBaseDigits inPureEvalMode isBool isInt pathExists
-      genericClosure readFile;
+      genericClosure readFile neq;
     inherit (self.fixedPoints) fix fix' converge extends composeExtensions
       composeManyExtensions makeExtensible makeExtensibleWithCustomName
       toExtension;
diff --git a/lib/trivial.nix b/lib/trivial.nix
index 0e196018961c..f9c3ac02a835 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -382,6 +382,27 @@ in {
     f:
     a: if a == null then a else f a;
 
+  /**
+    Equivalent to the "!=" operator, useful for constructing simple predicates.
+
+    # Inputs
+
+    `x`
+
+    : Left-Hand side
+
+    `y`
+
+    : Left-Hand side
+
+    # Type
+
+    ```
+    neq :: x -> b -> bool
+    ```
+  */
+  neq = x: y: x != y;
+
   # Pull in some builtins not included elsewhere.
   inherit (builtins)
     pathExists readFile isBool
