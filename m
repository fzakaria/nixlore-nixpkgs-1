From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] liboping: fix cross build
Date: Thu, 10 Apr 2025 11:39:28 +0000
Message-ID: <397650.patch.6cea7d279245@nixpkgs.nixlore.dev>
In-Reply-To: <397650@nixpkgs.nixlore.dev>
References: <397650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397650/commits/6cea7d2792452372f58387216a9f1ac3c1831912
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liboping/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liboping/package.nix b/pkgs/by-name/li/liboping/package.nix
index fefd39aee363..bbedee7b81eb 100644
--- a/pkgs/by-name/li/liboping/package.nix
+++ b/pkgs/by-name/li/liboping/package.nix
@@ -4,6 +4,7 @@
   fetchpatch,
   ncurses ? null,
   perl ? null,
+  pkg-config,
   lib,
 }:
 
@@ -32,12 +33,24 @@ stdenv.mkDerivation rec {
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=format-truncation";
 
+  nativeBuildInputs = [
+    perl
+    pkg-config
+  ];
+
   buildInputs = [
     ncurses
     perl
   ];
 
-  configureFlags = lib.optional (perl == null) "--with-perl-bindings=no";
+  configureFlags = [
+    "ac_cv_func_malloc_0_nonnull=yes"
+  ] ++ lib.optional (perl == null) "--with-perl-bindings=no";
+
+  buildFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "LD=${stdenv.cc.targetPrefix}cc"
+  ];
 
   meta = with lib; {
     description = "C library to generate ICMP echo requests (a.k.a. ping packets)";
