From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gcc{6,7,8,9,10,11}: fix cross-compiler build on x86_64-darwin
Date: Sun, 03 Dec 2023 11:57:45 +0000
Message-ID: <271850.patch.bcc0bb7e0653@nixpkgs.nixlore.dev>
In-Reply-To: <271850@nixpkgs.nixlore.dev>
References: <271850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271850/commits/bcc0bb7e06533b66f43ae06588c1aff350132748
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building a cross-compiler fails due to register storage class specifier
errors when building with clang 16 due to its defaulting to C++17.
Downgrading the error allows the older cross-compilers to build.

(cherry picked from commit f2a7764cab5799d2a68e6771679780303b5b3afa)
---
 pkgs/development/compilers/gcc/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 16f5d32fe9f8..341ba6ed71de 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -414,7 +414,11 @@ lib.pipe ((callFile ./common/builder.nix {}) ({
     badPlatforms = if targetPlatform != hostPlatform then [ "aarch64-darwin" ] else [ ];
   };
 } // optionalAttrs is7 {
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.cc.isClang && langFortran) "-Wno-unused-command-line-argument";
+  NIX_CFLAGS_COMPILE = lib.optionalString (stdenv.cc.isClang && langFortran) "-Wno-unused-command-line-argument"
+    # Downgrade register storage class specifier errors to warnings when building a cross compiler from a clang stdenv.
+    + lib.optionalString (stdenv.cc.isClang && targetPlatform != hostPlatform) " -Wno-register";
+} // optionalAttrs (!is7 && !atLeast12 && stdenv.cc.isClang && targetPlatform != hostPlatform) {
+  NIX_CFLAGS_COMPILE = "-Wno-register";
 } // lib.optionalAttrs (!atLeast10 && stdenv.targetPlatform.isDarwin) {
   # GCC <10 requires default cctools `strip` instead of `llvm-strip` used by Darwin bintools.
   preBuild = ''
