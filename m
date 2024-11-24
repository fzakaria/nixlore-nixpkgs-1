From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rippled: fix build
Date: Sun, 24 Nov 2024 12:24:06 +0000
Message-ID: <358700.patch.89f7ebf3c18d@nixpkgs.nixlore.dev>
In-Reply-To: <358700@nixpkgs.nixlore.dev>
References: <358700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358700/commits/89f7ebf3c18dd78526950c5f7719543653741d79
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e02875dc3d8304d5b13e5153d85230121164cc63)
---
 pkgs/servers/rippled/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/rippled/default.nix b/pkgs/servers/rippled/default.nix
index 83ceee00f45f..5c121e89e385 100644
--- a/pkgs/servers/rippled/default.nix
+++ b/pkgs/servers/rippled/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchgit, fetchurl, fetchpatch, git, cmake, pkg-config
-, openssl, boost, grpc, protobuf, libnsl, rocksdb_6_23, snappy }:
+, openssl, boost, grpc, protobuf_21, libnsl, rocksdb_6_23, snappy }:
 
 let
   sqlite3 = fetchurl rec {
@@ -115,11 +115,21 @@ in stdenv.mkDerivation rec {
   cmakeFlags = ["-Dstatic=OFF" "-DBoost_NO_BOOST_CMAKE=ON" "-DSNAPPY_INCLUDE_DIR=${snappy}/include" ];
 
   nativeBuildInputs = [ pkg-config cmake git ];
-  buildInputs = [ openssl openssl.dev boostSharedStatic grpc protobuf libnsl rocksdb_6_23 snappy ];
+  buildInputs = [ openssl openssl.dev boostSharedStatic grpc protobuf_21 libnsl rocksdb_6_23 snappy ];
 
   preConfigure = ''
     export HOME=$PWD
 
+    git config --global --add safe.directory ${rocksdb}/.git
+    git config --global --add safe.directory ${docca}/.git
+    git config --global --add safe.directory ${lz4}/.git
+    git config --global --add safe.directory ${libarchive}/.git
+    git config --global --add safe.directory ${soci}/.git
+    git config --global --add safe.directory ${nudb}/.git
+    git config --global --add safe.directory ${google-benchmark}/.git
+    git config --global --add safe.directory ${google-test}/.git
+    git config --global --add safe.directory ${date}/.git
+
     git config --global protocol.file.allow always
     git config --global url."file://${rocksdb}".insteadOf "${rocksdb.url}"
     git config --global url."file://${docca}".insteadOf "${docca.url}"
