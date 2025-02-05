From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/using/overlays: Use `self` for Nixpkgs functions
Date: Wed, 05 Feb 2025 01:39:34 +0000
Message-ID: <379462.patch.ae40a8aabbae@nixpkgs.nixlore.dev>
In-Reply-To: <379462@nixpkgs.nixlore.dev>
References: <379462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379462/commits/ae40a8aabbae911cf7c34060bac690a64fcc97fd
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per infinisil's good advice here:
https://discourse.nixos.org/t/in-overlays-when-to-use-self-vs-super/2968/12
---
 doc/using/overlays.chapter.md | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
index 46200730f0b2..baee6555e2ea 100644
--- a/doc/using/overlays.chapter.md
+++ b/doc/using/overlays.chapter.md
@@ -51,17 +51,17 @@ self: super:
   boost = super.boost.override {
     python = self.python3;
   };
-  rr = super.callPackage ./pkgs/rr {
+  rr = self.callPackage ./pkgs/rr {
     stdenv = self.stdenv_32bit;
   };
 }
 ```
 
-The first argument (`self`) corresponds to the final package set. You should use this set for the dependencies of all packages specified in your overlay. For example, all the dependencies of `rr` in the example above come from `self`, as well as the overridden dependencies used in the `boost` override.
+The first argument (`self`) corresponds to the final package set. You should use this set for the dependencies of all packages specified in your overlay, as well as for any functions that you are not overriding. For example, the `stdenv` dependency of `rr` in the example above, and the `callPackage` function, come from `self`. So does the `python` dependency used in the `boost` override.
 
-The second argument (`super`) corresponds to the result of the evaluation of the previous stages of Nixpkgs. It does not contain any of the packages added by the current overlay, nor any of the following overlays. This set should be used either to refer to packages you wish to override, or to access functions defined in Nixpkgs. For example, the original recipe of `boost` in the above example, comes from `super`, as well as the `callPackage` function.
+The second argument (`super`) corresponds to the result of the evaluation of the previous stages of Nixpkgs. It does not contain any of the packages added by the current overlay, nor any of the following overlays. This set should be used either to refer to packages you wish to override, or to access the old implementation of functions defined in Nixpkgs. For example, the original recipe of `boost` in the above example, comes from `super`.
 
-The value returned by this function should be a set similar to `pkgs/top-level/all-packages.nix`, containing overridden and/or new packages.
+The value returned by this function should be a set similar to `pkgs/top-level/all-packages.nix`, containing overridden and/or new packages and functions.
 
 Overlays are similar to other methods for customizing Nixpkgs, in particular the `packageOverrides` attribute described in [](#sec-modify-via-packageOverrides). Indeed, `packageOverrides` acts as an overlay with only the `super` argument. It is therefore appropriate for basic use, but overlays are more powerful and easier to distribute.
 
