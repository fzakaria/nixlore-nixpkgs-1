From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] folly: reorder attributes
Date: Tue, 19 Nov 2024 15:13:21 +0000
Message-ID: <357299.patch.2fcd56c3cd92@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/2fcd56c3cd922290cf1347fae8cf2f46df9fbbf4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 593f78887a31e513b07aa0bd0a3edb2b74d4e3aa)
---
 pkgs/by-name/fo/folly/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index edcea827a46d..b12cab0d390d 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -31,6 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "folly";
   version = "2024.03.11.00";
 
+  # split outputs to reduce downstream closure sizes
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "folly";
@@ -69,11 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
   # jemalloc headers are required in include/folly/portability/Malloc.h
   propagatedBuildInputs = lib.optional stdenv.hostPlatform.isLinux jemalloc;
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-DFOLLY_MOBILE=${if follyMobile then "1" else "0"}"
-    "-fpermissive"
-  ];
-
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
 
@@ -87,10 +88,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_LIBDIR=lib"
   ];
 
-  # split outputs to reduce downstream closure sizes
-  outputs = [
-    "out"
-    "dev"
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-DFOLLY_MOBILE=${if follyMobile then "1" else "0"}"
+    "-fpermissive"
   ];
 
   # patch prefix issues again
