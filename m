From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] freshBootstrapTools: nixfmt make-bootstrap-tools.nix
Date: Sat, 27 Jul 2024 18:40:22 +0000
Message-ID: <330481.patch.91e1f1c9d6dc@nixpkgs.nixlore.dev>
In-Reply-To: <330481@nixpkgs.nixlore.dev>
References: <330481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330481/commits/91e1f1c9d6dc7c80e6940e73d43b66aba6e4d2a9
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/make-bootstrap-tools.nix | 37 +++++++++++++--------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
index 0a81b86be5ea..b8189ccf2456 100644
--- a/pkgs/stdenv/darwin/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
@@ -9,16 +9,22 @@
 }:
 
 let
-  cross = if crossSystem != null
-    then { inherit crossSystem; }
-    else {};
-
-  custom-bootstrap = if bootstrapFiles != null
-    then { stdenvStages = args:
-            let args' = args // { bootstrapFiles = bootstrapFiles; };
-            in (import "${pkgspath}/pkgs/stdenv/darwin" args');
-         }
-    else {};
+  cross = if crossSystem != null then { inherit crossSystem; } else { };
+
+  custom-bootstrap =
+    if bootstrapFiles != null then
+      {
+        stdenvStages =
+          args:
+          let
+            args' = args // {
+              bootstrapFiles = bootstrapFiles;
+            };
+          in
+          (import "${pkgspath}/pkgs/stdenv/darwin" args');
+      }
+    else
+      { };
 
   pkgs = import pkgspath ({ inherit localSystem; } // cross // custom-bootstrap);
 in
@@ -40,8 +46,13 @@ rec {
     # that platform.
     localSystem = if crossSystem != null then crossSystem else localSystem;
 
-    stdenvStages = args: let
-        args' = args // { inherit bootstrapFiles; };
-      in (import (test-pkgspath + "/pkgs/stdenv/darwin") args');
+    stdenvStages =
+      args:
+      let
+        args' = args // {
+          inherit bootstrapFiles;
+        };
+      in
+      (import (test-pkgspath + "/pkgs/stdenv/darwin") args');
   };
 }
