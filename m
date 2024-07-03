From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] release-cuda: refine the allowUnfreePredicate
Date: Wed, 03 Jul 2024 13:15:12 +0000
Message-ID: <324337.patch.e6f4eb647551@nixpkgs.nixlore.dev>
In-Reply-To: <324337@nixpkgs.nixlore.dev>
References: <324337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324337/commits/e6f4eb647551a1604f4fc6bf5744ff1c52f6db0b
X-GitHub-Login: arielhernandezmusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cuda.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
index dd31ef14df36..365e306455ac 100644
--- a/pkgs/top-level/release-cuda.nix
+++ b/pkgs/top-level/release-cuda.nix
@@ -12,6 +12,22 @@
         $ hydra-eval-jobs pkgs/top-level/release-cuda.nix -I .
 */
 
+let
+  ensureList = x: if builtins.isList x then x else [ x ];
+  allowUnfreePredicate =
+    p:
+    builtins.all (
+      license:
+      license.free
+      || license.redistributable
+      || builtins.elem license.shortName [
+        "CUDA EULA"
+        "cuDNN EULA"
+        "NVidia OptiX EULA"
+      ]
+    ) (ensureList p.meta.license);
+in
+
 {
   # The platforms for which we build Nixpkgs.
   supportedSystems ? [
@@ -22,8 +38,8 @@
   # Attributes passed to nixpkgs.
   nixpkgsArgs ? {
     config = {
+      inherit allowUnfreePredicate;
       "${variant}Support" = true;
-      allowUnfree = true;
       inHydra = true;
     };
   },
