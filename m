From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] suitesparse: fix build with GCC14
Date: Wed, 26 Mar 2025 15:43:13 +0000
Message-ID: <393413.patch.a61f67d8889c@nixpkgs.nixlore.dev>
In-Reply-To: <393413@nixpkgs.nixlore.dev>
References: <393413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393413/commits/a61f67d8889cf9b0c83d5301cd4f51fab4b5055d
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/suitesparse/default.nix         | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/science/math/suitesparse/default.nix b/pkgs/development/libraries/science/math/suitesparse/default.nix
index 040e8682426d..adb5b196a34b 100644
--- a/pkgs/development/libraries/science/math/suitesparse/default.nix
+++ b/pkgs/development/libraries/science/math/suitesparse/default.nix
@@ -93,11 +93,17 @@ effectiveStdenv.mkDerivation rec {
       "LAPACK=-llapack"
     ];
 
-  env = lib.optionalAttrs effectiveStdenv.hostPlatform.isDarwin {
-    # Ensure that there is enough space for the `fixDarwinDylibNames` hook to
-    # update the install names of the output dylibs.
-    NIX_LDFLAGS = "-headerpad_max_install_names";
-  };
+  env =
+    {
+      # in GCC14 these two warnings were promoted to error
+      # let's make them warnings again to fix the build failure
+      NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration -Wno-error=incompatible-pointer-types";
+    }
+    // lib.optionalAttrs effectiveStdenv.hostPlatform.isDarwin {
+      # Ensure that there is enough space for the `fixDarwinDylibNames` hook to
+      # update the install names of the output dylibs.
+      NIX_LDFLAGS = "-headerpad_max_install_names";
+    };
 
   buildFlags = [
     # Build individual shared libraries, not demos
