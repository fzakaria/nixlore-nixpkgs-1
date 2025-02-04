From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbd: fix cross compilation to musl
Date: Tue, 04 Feb 2025 14:38:48 +0000
Message-ID: <379351.patch.b87794feb72f@nixpkgs.nixlore.dev>
In-Reply-To: <379351@nixpkgs.nixlore.dev>
References: <379351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379351/commits/b87794feb72f08945a9112710407431d8b2c3526
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assume that malloc works properly if cross compiling.
---
 pkgs/by-name/kb/kbd/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/kb/kbd/package.nix b/pkgs/by-name/kb/kbd/package.nix
index 4bf9cb4325b9..c85e05fc552f 100644
--- a/pkgs/by-name/kb/kbd/package.nix
+++ b/pkgs/by-name/kb/kbd/package.nix
@@ -33,11 +33,16 @@ stdenv.mkDerivation rec {
     "dev"
   ];
 
-  configureFlags = [
-    "--enable-optional-progs"
-    "--enable-libkeymap"
-    "--disable-nls"
-  ];
+  configureFlags =
+    [
+      "--enable-optional-progs"
+      "--enable-libkeymap"
+      "--disable-nls"
+    ]
+    ++ lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [
+      "ac_cv_func_malloc_0_nonnull=yes"
+      "ac_cv_func_realloc_0_nonnull=yes"
+    ];
 
   patches = [
     ./search-paths.patch
