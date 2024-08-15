From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fastjar: adopt and rewrite
Date: Thu, 15 Aug 2024 01:53:42 +0000
Message-ID: <334748.patch.8116e12b9add@nixpkgs.nixlore.dev>
In-Reply-To: <334748@nixpkgs.nixlore.dev>
References: <334748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334748/commits/8116e12b9add9329e74896030efd416267a5385f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixfmt-rfc-style
- finalAttrs
- split outputs
- strictDeps
- meta.mainProgram
---
 pkgs/by-name/fa/fastjar/package.nix | 47 +++++++++++++++++++----------
 1 file changed, 31 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/fa/fastjar/package.nix b/pkgs/by-name/fa/fastjar/package.nix
index c81df42edb11..51b41d5e8197 100644
--- a/pkgs/by-name/fa/fastjar/package.nix
+++ b/pkgs/by-name/fa/fastjar/package.nix
@@ -1,31 +1,46 @@
-{ fetchurl, lib, stdenv, zlib }:
-
-stdenv.mkDerivation rec {
+{
+  lib,
+  fetchzip,
+  stdenv,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "fastjar";
   version = "0.98";
 
-  src = fetchurl {
-    url = "https://download.savannah.gnu.org/releases/fastjar/fastjar-${version}.tar.gz";
-    sha256 = "0iginbz2m15hcsa3x4y7v3mhk54gr1r7m3ghx0pg4n46vv2snmpi";
+  src = fetchzip {
+    pname = "fastjar-source";
+    inherit (finalAttrs) version;
+    url = "https://download.savannah.gnu.org/releases/fastjar/fastjar-${finalAttrs.version}.tar.gz";
+    hash = "sha256-8VyKNQaPLrXAy/UEm2QkBx56SSSoLdU/7w4IwrxbsQc=";
   };
 
+  outputs = [
+    "out"
+    "info"
+    "man"
+  ];
+
   buildInputs = [ zlib ];
 
+  strictDeps = true;
+
   doCheck = true;
 
   meta = {
+    homepage = "https://savannah.nongnu.org/projects/fastjar/";
     description = "Fast Java archiver written in C";
-
     longDescription = ''
-      Fastjar is a version of Sun's `jar' utility, written entirely in C, and
-      therefore quite a bit faster.  Fastjar can be up to 100x faster than
-      the stock `jar' program running without a JIT.
+      FastJar is an attempt at creating a feature-for-feature copy of Sun's
+      JDK's 'jar' command.  Sun's jar (or Blackdown's for that matter) is
+      written entirely in Java which makes it dog slow.  Since FastJar is
+      written in C, it can create the same .jar file as Sun's tool in a fraction
+      of the time.
     '';
-
-    homepage = "https://savannah.nongnu.org/projects/fastjar/";
-
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
+    mainProgram = "fastjar";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.all;
   };
-}
+})
