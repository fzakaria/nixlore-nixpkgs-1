From: "Valentin Gagarin" <valentin@gagarin.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docs: make sample code valid Nix expressions
Date: Fri, 08 Nov 2024 21:39:11 +0000
Message-ID: <354606.patch.317f7f1a4c59@nixpkgs.nixlore.dev>
In-Reply-To: <354606@nixpkgs.nixlore.dev>
References: <354606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354606/commits/317f7f1a4c599086cac578ba6e29369497fbcec6
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fixed-points.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index ccc897755c11..1de5351d95aa 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -160,7 +160,9 @@ rec {
     A fixed-point function returning an attribute set has the form
 
     ```nix
-    final: { # attributes }
+    final: {
+      # attributes
+    }
     ```
 
     where `final` refers to the lazily evaluated attribute set returned by the fixed-point function.
@@ -168,7 +170,9 @@ rec {
     An overlay to such a fixed-point function has the form
 
     ```nix
-    final: prev: { # attributes }
+    final: prev: {
+      # attributes
+    }
     ```
 
     where `prev` refers to the result of the original function to `final`, and `final` is the result of the composition of the overlay and the original function.
@@ -177,8 +181,12 @@ rec {
 
     ```nix
     let
-      f = final: { # attributes };
-      overlay = final: prev: { # attributes };
+      f = final: {
+        # attributes
+      };
+      overlay = final: prev: {
+        # attributes
+      };
     in extends overlay f;
     ```
 
@@ -186,8 +194,12 @@ rec {
 
     ```nix
     let
-      f = final: { # attributes };
-      overlay = final: prev: { # attributes };
+      f = final: {
+        # attributes
+      };
+      overlay = final: prev: {
+        # attributes
+      };
       g = extends overlay f;
     in fix g
     ```
