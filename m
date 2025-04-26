From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] netcdf: Make mpi build optional
Date: Sat, 26 Apr 2025 15:16:22 +0000
Message-ID: <402061.patch.a5a5805ce0ff@nixpkgs.nixlore.dev>
In-Reply-To: <402061@nixpkgs.nixlore.dev>
References: <402061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402061/commits/a5a5805ce0ffbdc492d3431ed07668f75c9f85cc
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcdf/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ne/netcdf/package.nix b/pkgs/by-name/ne/netcdf/package.nix
index 42aa89ab7d94..b9bfa0de107e 100644
--- a/pkgs/by-name/ne/netcdf/package.nix
+++ b/pkgs/by-name/ne/netcdf/package.nix
@@ -46,15 +46,17 @@ stdenv.mkDerivation rec {
     libxml2 # xml2-config
   ];
 
-  buildInputs = [
-    curl
-    hdf5
-    libxml2
-    mpi
-    bzip2
-    libzip
-    zstd
-  ] ++ lib.optional szipSupport szip;
+  buildInputs =
+    [
+      curl
+      hdf5
+      libxml2
+      bzip2
+      libzip
+      zstd
+    ]
+    ++ lib.optional szipSupport szip
+    ++ lib.optional mpiSupport mpi;
 
   strictDeps = true;
 
