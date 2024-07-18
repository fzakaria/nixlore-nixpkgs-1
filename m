From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] musl: use compat headers from Projeto Pindorama
Date: Thu, 18 Jul 2024 02:18:14 +0000
Message-ID: <328072.patch.bc10eb32f5f9@nixpkgs.nixlore.dev>
In-Reply-To: <328072@nixpkgs.nixlore.dev>
References: <328072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328072/commits/bc10eb32f5f97b0463a7a88d54977efc95e85276
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musl/package.nix |  4 +--
 pkgs/by-name/mu/musl/sources.nix | 42 +++++++++-----------------------
 2 files changed, 13 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index 39e751ff93b1..19459d9dff50 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -129,9 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
       ''ln -rs ''${!outputLib}/lib/libc.so ''${!outputLib}/lib/libc.musl-${arch}.so.1'')
     (lib.optionalString useBSDCompatHeaders
       ''
-        install -D ${sources.queue_h.src} ''${!outputDev}/include/sys/queue.h
-        install -D ${sources.cdefs_h.src} ''${!outputDev}/include/sys/cdefs.h
-        install -D ${sources.tree_h.src} ''${!outputDev}/include/sys/tree.h
+        install -D ${sources.musl-compat.src}/src/{cdefs,queue,tree}.h ''${!outputDev}/include/sys/
       '')
   ];
 
diff --git a/pkgs/by-name/mu/musl/sources.nix b/pkgs/by-name/mu/musl/sources.nix
index 321be326d3ed..530eedd8953e 100644
--- a/pkgs/by-name/mu/musl/sources.nix
+++ b/pkgs/by-name/mu/musl/sources.nix
@@ -1,39 +1,21 @@
 {
   lib,
+  fetchFromGitHub,
   fetchurl,
 }:
 
 {
-  # From Alpine, I suppose...
-  cdefs_h = {
-    pname = "sys-cdefs.h";
-    version = "0-unstable-2023-01-21";
-
-    src =  fetchurl {
-      url = "https://git.alpinelinux.org/aports/plain/main/libc-dev/sys-cdefs.h?id=7ca0ed62d4c0d713d9c7dd5b9a077fba78bce578";
-      hash = "sha256-MLttfg4LYfzZXYMMN2yCmmFLzkaDwbl+BsIB7Cxug5o=";
-    };
-  };
-
-  # From NetBSD - should we pick them from original sources?
-  queue_h = {
-    pname = "sys-queue.h";
-    version = "0-unstable-2023-01-21";
-
-    src = fetchurl {
-      url = "http://git.alpinelinux.org/aports/plain/main/libc-dev/sys-queue.h?id=7ca0ed62d4c0d713d9c7dd5b9a077fba78bce578";
-      hash = "sha256-wTQH7dDjO+c8rnJRTLI0+GEuHA5UQByUSNr/06JAFYs=";
-    };
-  };
-
-  # From NetBSD - should we pick them from original sources?
-  tree_h = {
-    pname = "sys-tree.h";
-    version = "0-unstable-2023-01-21";
-
-    src = fetchurl {
-      url = "http://git.alpinelinux.org/aports/plain/main/libc-dev/sys-tree.h?id=7ca0ed62d4c0d713d9c7dd5b9a077fba78bce578";
-      hash = "sha256-4eSYp5vxYKV2b6Vg8rB7IG/on+IaYmAMd9cuAKaZL5I=";
+  # A new source for compat headers: Projeto Pindorama!
+  # They did a nice work of seeking the history of them, so let's use it
+  musl-compat = {
+    pname = "musl-compat";
+    version = "0-unstable-2023-06-01";
+
+    src = fetchFromGitHub {
+      owner = "Projeto-Pindorama";
+      repo = "musl-compat";
+      rev = "15a3f6047b5efdeebf07ccdce8ced33692c1bd1c";
+      hash = "sha256-hwlHOuVSX+54q47fbzmQFY1TPFn7Bp7S5y/vKa6cMHA=";
     };
   };
 
