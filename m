From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Revert "nodejs_18: fix build with clang 16 mk2"
Date: Sun, 05 Jan 2025 15:21:37 +0000
Message-ID: <371149.patch.858190e02c09@nixpkgs.nixlore.dev>
In-Reply-To: <371149@nixpkgs.nixlore.dev>
References: <371149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371149/commits/858190e02c09aeb0088957008ba51a347a72b6df
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libc++ 19 no longer supports Clang < 17.

This reverts commit b034e4cbf12f7c0d749674c102e31e6a47fa2d7f.

(cherry picked from commit 42ef3589e685ba2ba10a67928341e5a40e225038)
---
 pkgs/development/web/nodejs/v18.nix | 20 --------------------
 1 file changed, 20 deletions(-)

diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
index ae1f670f8c25..56e54d6fba9e 100644
--- a/pkgs/development/web/nodejs/v18.nix
+++ b/pkgs/development/web/nodejs/v18.nix
@@ -1,9 +1,6 @@
 {
   callPackage,
   lib,
-  overrideCC,
-  pkgs,
-  buildPackages,
   openssl,
   python311,
   fetchpatch2,
@@ -11,25 +8,8 @@
 }:
 
 let
-  # Clang 16+ cannot build Node v18 due to -Wenum-constexpr-conversion errors.
-  # Use an older version of clang with the current libc++ for compatibility (e.g., with icu).
-  ensureCompatibleCC =
-    packages:
-    if packages.stdenv.cc.isClang && lib.versionAtLeast (lib.getVersion packages.stdenv.cc.cc) "16" then
-      overrideCC packages.llvmPackages_15.stdenv (
-        packages.llvmPackages_15.stdenv.cc.override {
-          inherit (packages.llvmPackages) libcxx;
-        }
-      )
-    else
-      packages.stdenv;
-
   buildNodejs = callPackage ./nodejs.nix {
     inherit openssl;
-    stdenv = ensureCompatibleCC pkgs;
-    buildPackages = buildPackages // {
-      stdenv = ensureCompatibleCC buildPackages;
-    };
     python = python311;
   };
 
