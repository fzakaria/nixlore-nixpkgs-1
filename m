From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lib.fixedPoints.toExtension: improve documentation
Date: Wed, 21 Aug 2024 22:08:34 +0000
Message-ID: <336414.patch.53a24f4a7c6e@nixpkgs.nixlore.dev>
In-Reply-To: <336414@nixpkgs.nixlore.dev>
References: <336414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336414/commits/53a24f4a7c6e39153d26d107da52392620e932a5
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 lib/fixed-points.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index 13a4e8d2b118..ccc897755c11 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -444,21 +444,20 @@ rec {
 
     `toExtension` is the `toFunction` for extending functions (a.k.a. extensions or overlays).
     It converts a non-function or a single-argument function to an extending function,
-    while returning a double-argument function as-is.
+    while returning a two-argument function as-is.
 
-    That is, it takes one of `x`, `prev: x`, or `final: prev: x`,
-    and returns `final: prev: x`, where `x` is not a function.
+    That is, it takes a value of the shape `x`, `prev: x`, or `final: prev: x`,
+    and returns `final: prev: x`, assuming `x` is not a function.
 
-    This function is extracted from the implementation of
-    the fixed-point arguments support of `stdenv.mkDerivation`.
+    This function takes care of the input to `stdenv.mkDerivation`'s
+    `overrideAttrs` function.
     It bridges the gap between `<pkg>.overrideAttrs`
-    before and after the overlay-style support,
-    as well as `config.packageOverrides` and `config.overlays` in `pkgs`.
+    before and after the overlay-style support.
 
     # Inputs
 
     `f`
-    : The function or non-function to convert to an extending function.
+    : The function or value to convert to an extending function.
 
     # Type
 
@@ -509,6 +508,6 @@ rec {
         # f is (prev: { ... })
         fPrev
     else
-      # f is { ... }
+      # f is not a function; probably { ... }
       final: prev: f;
 }
