From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.fixedPoints.converge: Deprecate
Date: Thu, 21 Dec 2023 02:26:20 +0000
Message-ID: <275760.patch.0255622f65df@nixpkgs.nixlore.dev>
In-Reply-To: <275760@nixpkgs.nixlore.dev>
References: <275760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275760/commits/0255622f65dfc39ca51e4eadd0c04bac8b6a4112
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fixed-points.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index 3b5fdc9e8ea1..242dd4cb4a3a 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -92,15 +92,22 @@ rec {
     0
     ```
 
+    :::{.warning}
+    This function is deprecated, see <https://github.com/NixOS/nixpkgs/pull/275760> for alternatives.
+    :::
+
     Type: (a -> a) -> a -> a
   */
-  converge = f: x:
-    let
-      x' = f x;
-    in
-      if x' == x
-      then x
-      else converge f x';
+  converge =
+    lib.warn "lib.converge is deprecated, see https://github.com/NixOS/nixpkgs/pull/275760 for alternatives."
+    (f: x:
+      let
+        x' = f x;
+      in
+        if x' == x
+        then x
+        else converge f x'
+    );
 
   /*
     Modify the contents of an explicitly recursive attribute set in a way that
