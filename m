From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/top-level/release-lib.nix: support cross system
Date: Sat, 15 Feb 2025 06:48:22 +0000
Message-ID: <382245.patch.5ce58a4051ac@nixpkgs.nixlore.dev>
In-Reply-To: <382245@nixpkgs.nixlore.dev>
References: <382245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382245/commits/5ce58a4051ac0f4a3f8e0c8c5cc87f13b9baf361
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-lib.nix | 31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
index a6c417bd2261..2c458fe83c0a 100644
--- a/pkgs/top-level/release-lib.nix
+++ b/pkgs/top-level/release-lib.nix
@@ -1,7 +1,7 @@
 {
   supportedSystems,
   system ? builtins.currentSystem,
-  packageSet ? (import ../..),
+  packageSet ? (import ./default.nix),
   scrubJobs ? true,
   # Attributes passed to nixpkgs. Don't build packages marked as unfree.
   nixpkgsArgs ? {
@@ -43,7 +43,12 @@ let
 
   pkgs = packageSet (
     recursiveUpdate {
-      inherit system;
+      localSystem = {
+        inherit system;
+      };
+      crossSystem = {
+        inherit system;
+      };
       config.allowUnsupportedSystem = true;
     } nixpkgsArgs
   );
@@ -58,7 +63,24 @@ let
   mkPkgsFor =
     crossSystem:
     let
-      packageSet' = args: packageSet (args // { inherit crossSystem; } // nixpkgsArgs);
+      packageSet' =
+        args:
+        let
+          args' =
+            args
+            // nixpkgsArgs
+            // {
+              localSystem = (nixpkgsArgs.localSystem or { }) // {
+                inherit system;
+              };
+            };
+        in
+        packageSet (
+          args'
+          // lib.optionalAttrs (args' ? crossSystem || crossSystem != null) {
+            crossSystem = (args'.crossSystem or { }) // crossSystem;
+          }
+        );
 
       pkgs_x86_64_linux = packageSet' { system = "x86_64-linux"; };
       pkgs_i686_linux = packageSet' { system = "i686-linux"; };
@@ -110,7 +132,8 @@ let
       examplesByConfig = flip mapAttrs' systems.examples (
         _: crossSystem:
         nameValuePair crossSystem.config {
-          inherit crossSystem;
+          crossSystem =
+            lib.optionalAttrs (crossSystem != null) crossSystem // (nixpkgsArgs.crossSystem or { });
           pkgsFor = mkPkgsFor crossSystem;
         }
       );
