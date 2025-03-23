From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] petsc: add serial tests
Date: Sun, 23 Mar 2025 13:59:50 +0000
Message-ID: <392392.patch.9b40829f4da2@nixpkgs.nixlore.dev>
In-Reply-To: <392392@nixpkgs.nixlore.dev>
References: <392392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392392/commits/9b40829f4da205eafd7947e5dbe9450ca1861f59
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index 85e0853d9bf0..712e56abba41 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -220,12 +220,18 @@ stdenv.mkDerivation (finalAttrs: {
         petsc = finalAttrs.finalPackage;
       }
     );
-    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
-      fullDeps = petsc.override {
-        withFullDeps = true;
-        withParmetis = false;
+    tests =
+      {
+        serial = petsc.override {
+          mpiSupport = false;
+        };
+      }
+      // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+        fullDeps = petsc.override {
+          withFullDeps = true;
+          withParmetis = false;
+        };
       };
-    };
   };
 
   setupHook = ./setup-hook.sh;
