From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lnav: add missing optional dependencies
Date: Wed, 20 Nov 2024 21:38:33 +0000
Message-ID: <357675.patch.62b205eff53a@nixpkgs.nixlore.dev>
In-Reply-To: <357675@nixpkgs.nixlore.dev>
References: <357675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357675/commits/62b205eff53af584754c4f96c103bd0d210ca3d3
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they are probed by ./configure
---
 pkgs/by-name/ln/lnav/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ln/lnav/package.nix b/pkgs/by-name/ln/lnav/package.nix
index 97d3bb182d45..29b3c3bc530f 100644
--- a/pkgs/by-name/ln/lnav/package.nix
+++ b/pkgs/by-name/ln/lnav/package.nix
@@ -12,6 +12,9 @@
   automake,
   curl,
   buildPackages,
+  re2c,
+  gpm,
+  libarchive,
   nix-update-script,
 }:
 
@@ -35,6 +38,7 @@ stdenv.mkDerivation rec {
     automake
     zlib
     curl.dev
+    re2c
   ];
   buildInputs = [
     bzip2
@@ -43,6 +47,8 @@ stdenv.mkDerivation rec {
     readline
     sqlite
     curl
+    gpm
+    libarchive
   ];
 
   preConfigure = ''
