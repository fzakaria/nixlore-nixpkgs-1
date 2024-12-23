From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftools: fix cross
Date: Mon, 23 Dec 2024 16:49:59 +0000
Message-ID: <367690.patch.24db2b71600d@nixpkgs.nixlore.dev>
In-Reply-To: <367690@nixpkgs.nixlore.dev>
References: <367690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367690/commits/24db2b71600ded70fca0b3655ea84f91ab6c0eb4
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: cccce2ac65dd ("linuxHeaders: 6.10 -> 6.12")
Closes: https://github.com/NixOS/nixpkgs/issues/366859
---
 pkgs/by-name/bp/bpftools/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bp/bpftools/package.nix b/pkgs/by-name/bp/bpftools/package.nix
index 8ed9b2723d18..88ec301bc356 100644
--- a/pkgs/by-name/bp/bpftools/package.nix
+++ b/pkgs/by-name/bp/bpftools/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   linuxHeaders,
+  buildPackages,
   libopcodes,
   libopcodes_2_38,
   libbfd,
@@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
     ./include-asm-types-for-ppc64le.patch
   ];
 
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
     python3
     bison
