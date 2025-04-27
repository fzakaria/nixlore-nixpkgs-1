From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] suricata: switch from hyperscan to vectorscan
Date: Sun, 27 Apr 2025 17:54:14 +0000
Message-ID: <402330.patch.0beba4e076b4@nixpkgs.nixlore.dev>
In-Reply-To: <402330@nixpkgs.nixlore.dev>
References: <402330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402330/commits/0beba4e076b4502ef069fb458610b67930834b8d
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/310772 for context.

We can now also build with hyperscan support on ARM64.
---
 pkgs/by-name/su/suricata/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/su/suricata/package.nix b/pkgs/by-name/su/suricata/package.nix
index 81f4a40e76f8..a1862b5c3d78 100644
--- a/pkgs/by-name/su/suricata/package.nix
+++ b/pkgs/by-name/su/suricata/package.nix
@@ -8,7 +8,6 @@
   makeWrapper,
   elfutils,
   file,
-  hyperscan,
   jansson,
   libbpf_0,
   libcap_ng,
@@ -25,6 +24,7 @@
   nspr,
   pcre2,
   python3,
+  vectorscan,
   zlib,
   redisSupport ? true,
   valkey,
@@ -36,7 +36,6 @@
 }:
 let
   libmagic = file;
-  hyperscanSupport = stdenv.system == "x86_64-linux" || stdenv.system == "i686-linux";
 in
 stdenv.mkDerivation rec {
   pname = "suricata";
@@ -83,9 +82,9 @@ stdenv.mkDerivation rec {
       nspr
       pcre2
       python3
+      vectorscan
       zlib
     ]
-    ++ lib.optional hyperscanSupport hyperscan
     ++ lib.optionals redisSupport [
       valkey
       hiredis
@@ -121,13 +120,11 @@ stdenv.mkDerivation rec {
       "--enable-unix-socket"
       "--localstatedir=/var"
       "--sysconfdir=/etc"
+      "--with-libhs-includes=${lib.getDev vectorscan}/include/hs"
+      "--with-libhs-libraries=${lib.getLib vectorscan}/lib"
       "--with-libnet-includes=${libnet}/include"
       "--with-libnet-libraries=${libnet}/lib"
     ]
-    ++ lib.optionals hyperscanSupport [
-      "--with-libhs-includes=${hyperscan.dev}/include/hs"
-      "--with-libhs-libraries=${hyperscan}/lib"
-    ]
     ++ lib.optional redisSupport "--enable-hiredis"
     ++ lib.optionals rustSupport [
       "--enable-rust"
