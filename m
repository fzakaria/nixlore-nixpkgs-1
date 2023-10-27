From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/48] gcc: fix env for non-native builds
Date: Fri, 27 Oct 2023 11:34:09 +0000
Message-ID: <263773.patch.973714400f64@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/973714400f6496ded2731062e73762f2884fe08d
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E.g. needed for a static busybox build to build Nix.
---
 pkgs/development/compilers/gcc/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 25ee81c8c8a3..56b9b8fea9b1 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -387,19 +387,19 @@ lib.pipe ((callFile ./common/builder.nix {}) ({
     # Cross-compiling, we need gcc not to read ./specs in order to build the g++
     # compiler (after the specs for the cross-gcc are created). Having
     # LIBRARY_PATH= makes gcc read the specs from ., and the build breaks.
-    CPATH = optionals (targetPlatform == hostPlatform) (makeSearchPathOutput "dev" "include" ([]
+    CPATH = toString (optionals (targetPlatform == hostPlatform) (makeSearchPathOutput "dev" "include" ([]
       ++ optional (zlib != null) zlib
       ++ optional langJava boehmgc
       ++ optionals javaAwtGtk xlibs
       ++ optionals javaAwtGtk [ gmp mpfr ]
-    ));
+    )));
 
-    LIBRARY_PATH = optionals (targetPlatform == hostPlatform) (makeLibraryPath (
+    LIBRARY_PATH = toString (optionals (targetPlatform == hostPlatform) (makeLibraryPath (
       optional (zlib != null) zlib
       ++ optional langJava boehmgc
       ++ optionals javaAwtGtk xlibs
       ++ optionals javaAwtGtk [ gmp mpfr ]
-    ));
+    )));
 
     inherit (callFile ./common/extra-target-flags.nix { })
       EXTRA_FLAGS_FOR_TARGET
