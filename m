From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcdf: fix and enable strictDeps = true
Date: Sun, 01 Dec 2024 07:01:55 +0000
Message-ID: <360690.patch.7e90f2cfd599@nixpkgs.nixlore.dev>
In-Reply-To: <360690@nixpkgs.nixlore.dev>
References: <360690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360690/commits/7e90f2cfd59949ed610db57b254ec897afa001e5
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcdf/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netcdf/package.nix b/pkgs/by-name/ne/netcdf/package.nix
index 65e8b6f46dfd..4769a0963098 100644
--- a/pkgs/by-name/ne/netcdf/package.nix
+++ b/pkgs/by-name/ne/netcdf/package.nix
@@ -36,7 +36,11 @@ in stdenv.mkDerivation rec {
       --replace '#!/bin/bash' '${stdenv.shell}'
   '';
 
-  nativeBuildInputs = [ m4 removeReferencesTo ];
+  nativeBuildInputs = [
+    m4
+    removeReferencesTo
+    libxml2 # xml2-config
+  ];
 
   buildInputs = [
     curl
@@ -48,6 +52,8 @@ in stdenv.mkDerivation rec {
     zstd
   ] ++ lib.optional szipSupport szip;
 
+  strictDeps = true;
+
   passthru = {
     inherit mpiSupport mpi;
   };
