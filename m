From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] netdata: fix darwin
Date: Thu, 12 Sep 2024 23:40:28 +0000
Message-ID: <341472.patch.da31ab50f3ad@nixpkgs.nixlore.dev>
In-Reply-To: <341472@nixpkgs.nixlore.dev>
References: <341472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341472/commits/da31ab50f3ad9ed653423890137a7b453aa2dd01
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/netdata/default.nix | 40 +++++++++++++++------------
 pkgs/top-level/all-packages.nix       |  1 -
 2 files changed, 23 insertions(+), 18 deletions(-)

diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
index 1af6c4d9cb8a..9db4e7756858 100644
--- a/pkgs/tools/system/netdata/default.nix
+++ b/pkgs/tools/system/netdata/default.nix
@@ -2,13 +2,12 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  CoreFoundation,
-  IOKit,
   bash,
   buildGoModule,
   cmake,
   cups,
   curl,
+  darwin,
   freeipmi,
   go,
   google-cloud-cpp,
@@ -30,6 +29,7 @@
   ninja,
   nixosTests,
   openssl,
+  overrideSDK,
   pkg-config,
   protobuf,
   snappy,
@@ -42,14 +42,17 @@
   withDBengine ? true,
   withDebug ? false,
   withEbpf ? false,
-  withIpmi ? (!stdenv.isDarwin),
-  withNetfilter ? (!stdenv.isDarwin),
-  withNetworkViewer ? (!stdenv.isDarwin),
+  withIpmi ? (stdenv.isLinux),
+  withNetfilter ? (stdenv.isLinux),
+  withNetworkViewer ? (stdenv.isLinux),
   withSsl ? true,
-  withSystemdJournal ? (!stdenv.isDarwin),
+  withSystemdJournal ? (stdenv.isLinux),
   zlib,
 }:
-stdenv.mkDerivation (finalAttrs: {
+let
+  stdenv' = if stdenv.isDarwin then overrideSDK stdenv "11.0" else stdenv;
+in
+stdenv'.mkDerivation (finalAttrs: {
   version = "1.47.0";
   pname = "netdata";
 
@@ -92,16 +95,19 @@ stdenv.mkDerivation (finalAttrs: {
       libuv
       zlib
       libyaml
-      lm_sensors
-    ]
-    ++ lib.optionals stdenv.isDarwin [
-      CoreFoundation
-      IOKit
-      libossp_uuid
     ]
-    ++ lib.optionals (!stdenv.isDarwin) [
+    ++ lib.optionals stdenv.isDarwin (
+      with darwin.apple_sdk.frameworks;
+      [
+        CoreFoundation
+        IOKit
+        libossp_uuid
+      ]
+    )
+    ++ lib.optionals (stdenv.isLinux) [
       libcap
       libuuid
+      lm_sensors
     ]
     ++ lib.optionals withCups [ cups ]
     ++ lib.optionals withDBengine [ lz4 ]
@@ -147,7 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
       # Relocate one folder above.
       mv $out/usr/* $out/
     ''
-    + lib.optionalString (!stdenv.isDarwin) ''
+    + lib.optionalString (stdenv.isLinux) ''
       # rename this plugin so netdata will look for setuid wrapper
       mv $out/libexec/netdata/plugins.d/apps.plugin \
          $out/libexec/netdata/plugins.d/apps.plugin.org
@@ -177,7 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
       ''}
     '';
 
-  preConfigure = lib.optionalString (!stdenv.isDarwin) ''
+  preConfigure = ''
     export GOCACHE=$TMPDIR/go-cache
     export GOPATH=$TMPDIR/go
     export GOSUMDB=off
@@ -268,7 +274,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = with lib; {
-    broken = stdenv.isDarwin || stdenv.buildPlatform != stdenv.hostPlatform || withEbpf;
+    broken = stdenv.buildPlatform != stdenv.hostPlatform || withEbpf;
     description = "Real-time performance monitoring tool";
     homepage = "https://www.netdata.cloud/";
     changelog = "https://github.com/netdata/netdata/releases/tag/v${version}";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b931075d156..e662a84d170d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9664,7 +9664,6 @@ with pkgs;
   nerdctl = callPackage ../applications/networking/cluster/nerdctl { };
 
   netdata = callPackage ../tools/system/netdata {
-    inherit (darwin.apple_sdk.frameworks) CoreFoundation IOKit;
     protobuf = protobuf_21;
   };
   netdataCloud = netdata.override {
