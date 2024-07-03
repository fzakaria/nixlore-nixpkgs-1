From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release-cuda: refine the allowUnfreePredicate
Date: Wed, 03 Jul 2024 17:12:48 +0000
Message-ID: <324379.patch.015d2ea8ad87@nixpkgs.nixlore.dev>
In-Reply-To: <324379@nixpkgs.nixlore.dev>
References: <324379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324379/commits/015d2ea8ad876f003dcd825c40e61509da091f44
X-GitHub-Login: SomeoneSerge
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
