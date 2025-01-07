From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] fix
Date: Tue, 07 Jan 2025 00:18:01 +0000
Message-ID: <371613.patch.8a2d248bf5d7@nixpkgs.nixlore.dev>
In-Reply-To: <371613@nixpkgs.nixlore.dev>
References: <371613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371613/commits/8a2d248bf5d7016f3c41043d209582f6f25a567e
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/poc/foo-ext/package.nix | 21 +++++++++++--------
 pkgs/poc/mk-package.nix      | 40 +++++++++++++++++++-----------------
 2 files changed, 34 insertions(+), 27 deletions(-)

diff --git a/pkgs/poc/foo-ext/package.nix b/pkgs/poc/foo-ext/package.nix
index d1c653ea263b..cdb89a7ef05f 100644
--- a/pkgs/poc/foo-ext/package.nix
+++ b/pkgs/poc/foo-ext/package.nix
@@ -8,15 +8,17 @@
   prevAttrs:
   prevAttrs
   // {
+
     installPhase = ''
       ${prevAttrs.installPhase or ""}
       echo hello world $someVal
-      touch $lib
+      touch $out2
+
     '';
 
     outputs = [
       "out"
-      "dev"
+      "out2"
     ];
 
     someVal = "123";
@@ -31,21 +33,24 @@
       inherit (finalAttrs) someVal;
     };
 
-    myself = finalAttrs;
+    #myself = finalAttrs;
 
     bruv = finalAttrs.finalLayer1Attrs.__pkgs;
 
     lowerOutputz = finalAttrs.finalLayer1Attrs.outputs;
     currentLayerOutputz = finalAttrs.outputs;
   }
-)).overrideLayer1
+))
+
+.overrideLayer1
   (
     finalAttrs: prevAttrs:
     prevAttrs
     // {
-      outputs = [
-        "out"
-        "lib"
-      ];
+
+      stdenv = finalAttrs.__pkgs.stdenvNoCC; # we could have overwritten it on higher layers btw
+
+      x = prevAttrs;
+      y = finalAttrs;
     }
   )
diff --git a/pkgs/poc/mk-package.nix b/pkgs/poc/mk-package.nix
index 4c745255756d..18db39fbcb13 100644
--- a/pkgs/poc/mk-package.nix
+++ b/pkgs/poc/mk-package.nix
@@ -73,7 +73,7 @@ let
       outputSet = lib.listToAttrs (
         lib.map (output: {
           name = output;
-          value = finalAttrs.overrideAttrs (_: _: { outputName = output; });
+          value = finalAttrs.overrideLayer0 (_: _: { outputName = output; });
         }) outputs
       );
     };
@@ -108,6 +108,26 @@ let
       rattrs0' = finalAttrs: layer1ExtraTransformation finalAttrs (rattrs0 finalAttrs);
       finalLayer0Attrs = rattrs0' (finalLayer0Attrs // invisibleHelperAttrs) // visibleHelperAttrs;
 
+      invisibleHelperAttrs = layerAttrsSet;
+
+      layerAttrsSet = {
+        inherit
+          finalLayer3Attrs
+          finalLayer2Attrs
+          finalLayer1Attrs
+          finalLayer0Attrs
+          ;
+      };
+
+      visibleHelperAttrs = {
+        inherit
+          overrideLayer3
+          overrideLayer2
+          overrideLayer1
+          overrideLayer0
+          ;
+      };
+
       extraTransformations = {
         inherit
           layer3ExtraTransformation
@@ -143,24 +163,6 @@ let
           layer0ExtraTransformation = composeTransformations layer0ExtraTransformation transformation;
         };
 
-      invisibleHelperAttrs = {
-        inherit
-          finalLayer3Attrs
-          finalLayer2Attrs
-          finalLayer1Attrs
-          finalLayer0Attrs
-          ;
-      };
-
-      visibleHelperAttrs = {
-        inherit
-          overrideLayer3
-          overrideLayer2
-          overrideLayer1
-          overrideLayer0
-          ;
-      };
-
     in
     finalLayer0Attrs;
 in
