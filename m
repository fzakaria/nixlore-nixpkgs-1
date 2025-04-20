From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libofa: fix patch application
Date: Sun, 20 Apr 2025 10:39:29 +0000
Message-ID: <400309.patch.b2fcf2103461@nixpkgs.nixlore.dev>
In-Reply-To: <400309@nixpkgs.nixlore.dev>
References: <400309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400309/commits/b2fcf2103461be4537ce1e63209845ef09c7a04e
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change patches fail to apply as `$patches` contain compressed
tarball:

    applying patch /nix/store/yrl3bq4ag3787yq32zawxnd6nsyk4a8r-libofa_0.9.3-5.debian.tar.gz
    (Stripping trailing CRs from patch; use --binary to disable.)
    patching file lib/signal_op.cpp
    (Stripping trailing CRs from patch; use --binary to disable.)
    patching file examples/example.cpp
    (Stripping trailing CRs from patch; use --binary to disable.)

With `patch-2.8` it will become an error.
---
 pkgs/by-name/li/libofa/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libofa/package.nix b/pkgs/by-name/li/libofa/package.nix
index e1176a1ff2c6..242eacf9bd71 100644
--- a/pkgs/by-name/li/libofa/package.nix
+++ b/pkgs/by-name/li/libofa/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchzip,
   expat,
   curl,
   fftw,
@@ -17,11 +18,22 @@ stdenv.mkDerivation rec {
     sha256 = "184ham039l7lwhfgg0xr2vch2xnw1lwh7sid432mh879adhlc5h2";
   };
 
-  patches = fetchurl {
+  debian_patches = fetchzip {
     url = "mirror://debian/pool/main/libo/libofa/libofa_${version}-${deb_patch}.debian.tar.gz";
-    sha256 = "1rfkyz13cm8izm90c1xflp4rvsa24aqs6qpbbbqqcbmvzsj6j9yn";
+    hash = "sha256-tENhXSRcUP1PKm35IJyLUEEROze8UzxJzRx3VNAqo40=";
   };
 
+  patches = [
+    "${debian_patches}/patches/01_gcc41.diff"
+    "${debian_patches}/patches/02_example-open.diff"
+    "${debian_patches}/patches/03_example-size_type.diff"
+    "${debian_patches}/patches/04_libofa.pc-deps.diff"
+    "${debian_patches}/patches/05_gcc43.diff"
+    "${debian_patches}/patches/06_gcc44.diff"
+    "${debian_patches}/patches/fix_ftbfs.diff"
+    "${debian_patches}/patches/fix-ftbfs-gcc4.7.diff"
+  ];
+
   outputs = [
     "out"
     "dev"
