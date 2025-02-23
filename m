From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] darwin.network_cmds: 696 -> 698.60.4
Date: Sun, 23 Feb 2025 15:59:09 +0000
Message-ID: <384543.patch.f26fef287d6a@nixpkgs.nixlore.dev>
In-Reply-To: <384543@nixpkgs.nixlore.dev>
References: <384543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384543/commits/f26fef287d6a4a25ab709e948a4851fb2eabea92
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apple removed the `spray.x` source and replaced it with vendored
`rpcgen(1)` output for some reason. Not sure it’s worth trying to
undo that.

(cherry picked from commit b9dd1e6d908ec4b2882e06430201ae78aa7ac159)
---
 .../network_cmds/meson.build.in                | 18 +-----------------
 .../network_cmds/package.nix                   |  4 +---
 .../darwin/apple-source-releases/versions.json |  4 ++--
 3 files changed, 4 insertions(+), 22 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/network_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/network_cmds/meson.build.in
index 9e15c7c5c154..d0d0d08e559e 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/network_cmds/meson.build.in
+++ b/pkgs/os-specific/darwin/apple-source-releases/network_cmds/meson.build.in
@@ -19,21 +19,6 @@ add_global_arguments(
 )
 
 
-# Generators
-rpcgen_bin = find_program('rpcgen')
-rpcgen = generator(
-    rpcgen_bin,
-    arguments : [ '-c', '-o', '@OUTPUT@', '@INPUT@' ],
-    output : '@BASENAME@_xdr.c',
-)
-
-rpcgen_header = generator(
-    rpcgen_bin,
-    arguments : [ '-h', '-o', '@OUTPUT@', '@INPUT@' ],
-    output : '@BASENAME@.h',
-)
-
-
 # Dependencies
 cc = meson.get_compiler('c')
 
@@ -340,8 +325,7 @@ executable(
     install : true,
     sources : [
         'spray.tproj/spray.c',
-        rpcgen_header.process('spray.tproj/spray.x'),
-        rpcgen.process('spray.tproj/spray.x'),
+        'spray.tproj/spray_xdr.c',
     ],
 )
 install_man('spray.tproj/spray.8')
diff --git a/pkgs/os-specific/darwin/apple-source-releases/network_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/network_cmds/package.nix
index d9b115db5742..5d5829fd11d8 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/network_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/network_cmds/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   apple-sdk_11,
-  developer_cmds,
   fetchurl,
   libpcap,
   libresolv,
@@ -405,7 +404,7 @@ mkAppleDerivation {
     "man"
   ];
 
-  xcodeHash = "sha256-L5upfoE6uHsdFOzylTTH+UPftA96qdpnvgFcK5dmhgY=";
+  xcodeHash = "sha256-HkcIvKB4ektuk+3J/Sque8Pr5dMeNFZRlENuiu3KdsA=";
 
   patches = [
     # Some private headers depend on corecrypto, which we can’t use.
@@ -444,7 +443,6 @@ mkAppleDerivation {
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
 
   nativeBuildInputs = [
-    developer_cmds
     pkg-config
   ];
 
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index 907c5797a929..4d8b142d29b0 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -80,8 +80,8 @@
     "version": "44"
   },
   "network_cmds": {
-    "hash": "sha256-8aW3dAA/dfZTayGLHqzRqnVLmwJzRpvVmXL4eJGz5OQ=",
-    "version": "696"
+    "hash": "sha256-aGBsxdYW21QjTILxcR8tHufQKvkvmai9MKOCxBNZvmI=",
+    "version": "698.60.4"
   },
   "patch_cmds": {
     "hash": "sha256-foIoIMe+zgPISFmE10q4cwEUBhiah4nbD7UtjBumZYU=",
