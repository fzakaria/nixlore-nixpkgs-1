From: "Henner Zeller" <h.zeller@acm.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uim: 1.8.8 -> 1.8.9-unstable-2024-12-09
Date: Wed, 08 Jan 2025 03:03:09 +0000
Message-ID: <372012.patch.c8dc83232795@nixpkgs.nixlore.dev>
In-Reply-To: <372012@nixpkgs.nixlore.dev>
References: <372012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372012/commits/c8dc83232795edb2c12d481607e4e64d4badad18
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.8.8 and even 1.8.9 had a compile error, so updated to latest
git hash.
---
 pkgs/tools/inputmethods/uim/default.nix | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
index ffd3955a3181..8af690acc0c0 100644
--- a/pkgs/tools/inputmethods/uim/default.nix
+++ b/pkgs/tools/inputmethods/uim/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   shared-mime-info,
   autoconf,
   automake,
@@ -53,16 +52,16 @@ assert withNetworking -> curl != null && openssl != null;
 assert withFFI -> libffi != null;
 assert withMisc -> libeb != null;
 
-stdenv.mkDerivation rec {
-  version = "1.8.8";
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.8.9-unstable-2024-12-09";
   pname = "uim";
 
   src = fetchFromGitHub {
     owner = "uim";
     repo = "uim";
-    rev = "2c0958c9c505a87e70e344c2192e2e5123c71ea5";
+    rev = "8414899ca73cfc1ac628c4f58a56cffdf7036b0d";
     fetchSubmodules = true;
-    sha256 = "1hkjxi5r49gcna37m3jvykny5hz9ram4y8a3q7lw4qzr52mz9pdp";
+    hash = "sha256-5SCg8XVrtk7LAyJsWYhsB1mXN3dg3oC0tdXBS7L+tMc=";
   };
 
   nativeBuildInputs =
@@ -120,18 +119,6 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./data-hook.patch
-
-    # Pull upstream fix for -fno-common toolchains
-    #   https://github.com/uim/libgcroots/pull/4
-    (fetchpatch {
-      name = "libgcroots-fno-common.patch";
-      url = "https://github.com/uim/libgcroots/commit/7e39241344ad0663409e836560ae6b5eb231e1fc.patch";
-      sha256 = "0iifcl5lk8bvl0cflm47gkymg88aiwzj0gxh2aj3mqlyhvyx78nz";
-      # Patch comes from git submodule. Relocate as:
-      # a/include/private/gc_priv.h -> a/sigscheme/libgcroots/include/private/gc_priv.h
-      stripLen = 1;
-      extraPrefix = "sigscheme/libgcroots/";
-    })
   ];
 
   configureFlags =
@@ -188,4 +175,4 @@ stdenv.mkDerivation rec {
       oxij
     ];
   };
-}
+})
