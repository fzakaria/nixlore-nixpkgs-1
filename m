From: "r14c" <hello@r14c.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] add more missing deps to gl-utils and gl-math
Date: Tue, 25 Mar 2025 19:09:02 +0000
Message-ID: <393168.patch.c61c524c6beb@nixpkgs.nixlore.dev>
In-Reply-To: <393168@nixpkgs.nixlore.dev>
References: <393168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393168/commits/c61c524c6beb7b214aa2a7cec9bd07b0da56020d
X-GitHub-Login: r14c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/chicken/5/overrides.nix         | 25 +++++++++++++++----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index abacbb68b815..e07d9299dc28 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -103,7 +103,19 @@ in
     };
   freetype = addToBuildInputsWithPkgConfig pkgs.freetype;
   fuse = addToBuildInputsWithPkgConfig pkgs.fuse;
-  gl-utils = addPkgConfig;
+  gl-utils =
+    old:
+    (addPkgConfig old)
+    // (addToPropagatedBuildInputs (with chickenEggs; [
+      srfi-1
+      z3
+      matchable
+      miscmacros
+      srfi-42
+      srfi-99
+      epoxy
+      gl-math
+    ]) old);
   gl-math =
     old:
     {
@@ -117,7 +129,11 @@ in
         "-Wno-error=incompatible-function-pointer-types"
         "-Wno-error=int-conversion"
       ];
-    };
+    }
+    // (addToPropagatedBuildInputs (with chickenEggs; [
+      srfi-1
+      matchable
+    ]) old);
   glfw3 = addToBuildInputsWithPkgConfig pkgs.glfw3;
   glls = addPkgConfig;
   iconv = addToBuildInputs (lib.optional stdenv.hostPlatform.isDarwin pkgs.libiconv);
@@ -318,15 +334,14 @@ in
       old
     )
     // (addToPropagatedBuildInputs (with chickenEggs; [
+      bitstring
+      gl-type
       glfw3
       glls
-      gl-type
       hyperscene
       noise
-      hyperscene
       soil
       srfi-18
-      bitstring
     ]) old);
   iup = broken;
   kiwi = broken;
