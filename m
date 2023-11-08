From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocksdb: try building the db_bench utility
Date: Wed, 08 Nov 2023 07:44:44 +0000
Message-ID: <266211.patch.a5633bf26c5c@nixpkgs.nixlore.dev>
In-Reply-To: <266211@nixpkgs.nixlore.dev>
References: <266211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266211/commits/a5633bf26c5c0a7153cdf7bda119867d219ecc0e
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't finished:

1. make it optional
2. fix the patchelf call properly
3. get it working (it currently still misses the gflags library at
   runtime)
---
 pkgs/development/libraries/rocksdb/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
index e48c812b3912..cb29fb570da3 100644
--- a/pkgs/development/libraries/rocksdb/default.nix
+++ b/pkgs/development/libraries/rocksdb/default.nix
@@ -7,6 +7,7 @@
 , bzip2
 , lz4
 , snappy
+, gflags
 , zlib
 , zstd
 , windows
@@ -29,7 +30,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ninja ];
 
-  propagatedBuildInputs = [ bzip2 lz4 snappy zlib zstd ];
+  propagatedBuildInputs = [ bzip2 lz4 snappy zlib zstd gflags ];
 
   buildInputs = lib.optional enableJemalloc jemalloc
     ++ lib.optional stdenv.hostPlatform.isMinGW windows.mingw_w64_pthreads;
@@ -54,7 +55,7 @@ stdenv.mkDerivation rec {
     "-DPORTABLE=1"
     "-DWITH_JEMALLOC=${if enableJemalloc then "1" else "0"}"
     "-DWITH_JNI=0"
-    "-DWITH_BENCHMARK_TOOLS=0"
+    "-DWITH_BENCHMARK_TOOLS=1"
     "-DWITH_TESTS=1"
     "-DWITH_TOOLS=0"
     "-DWITH_CORE_TOOLS=1"
@@ -76,10 +77,11 @@ stdenv.mkDerivation rec {
   preInstall = ''
     mkdir -p $tools/bin
     cp tools/{ldb,sst_dump}${stdenv.hostPlatform.extensions.executable} $tools/bin/
+    cp db_bench${stdenv.hostPlatform.extensions.executable} $tools/bin/
   '' + lib.optionalString stdenv.isDarwin ''
     ls -1 $tools/bin/* | xargs -I{} install_name_tool -change "@rpath/librocksdb.${lib.versions.major version}.dylib" $out/lib/librocksdb.dylib {}
   '' + lib.optionalString (stdenv.isLinux && enableShared) ''
-    ls -1 $tools/bin/* | xargs -I{} patchelf --set-rpath $out/lib:${stdenv.cc.cc.lib}/lib {}
+    ls -1 $tools/bin/* | xargs -I{} patchelf --set-rpath $out/lib:${stdenv.cc.cc.lib}/lib:${lib.makeLibraryPath [bzip2 lz4 snappy zlib zstd]} {}
   '';
 
   # Old version doesn't ship the .pc file, new version puts wrong paths in there.
