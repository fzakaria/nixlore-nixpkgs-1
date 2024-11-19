From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] fbthrift: convert to new Darwin SDK pattern
Date: Tue, 19 Nov 2024 15:14:31 +0000
Message-ID: <357299.patch.c2510dd9f6e8@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/c2510dd9f6e87a88032e5aa641725e270c3a56ae
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a06e577d69e845ed472bd877955ad54e8be6bd7)
---
 .../libraries/fbthrift/default.nix            | 39 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/libraries/fbthrift/default.nix b/pkgs/development/libraries/fbthrift/default.nix
index b150283bb1cb..818404c06b84 100644
--- a/pkgs/development/libraries/fbthrift/default.nix
+++ b/pkgs/development/libraries/fbthrift/default.nix
@@ -17,6 +17,8 @@
   wangle,
   zlib,
   zstd,
+  apple-sdk_11,
+  darwinMinVersionHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -36,29 +38,30 @@ stdenv.mkDerivation rec {
     flex
   ];
 
-  cmakeFlags =
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=${if stdenv.hostPlatform.isDarwin then "OFF" else "ON"}"
+  ];
+
+  buildInputs =
     [
-      "-DBUILD_SHARED_LIBS=${if stdenv.hostPlatform.isDarwin then "OFF" else "ON"}"
+      double-conversion
+      fizz
+      folly
+      glog
+      gflags
+      libevent
+      libiberty
+      mvfst
+      openssl
+      wangle
+      zlib
+      zstd
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "-DCMAKE_OSX_DEPLOYMENT_TARGET=10.14" # For aligned allocation
+      apple-sdk_11
+      (darwinMinVersionHook "11.0")
     ];
 
-  buildInputs = [
-    double-conversion
-    fizz
-    folly
-    glog
-    gflags
-    libevent
-    libiberty
-    mvfst
-    openssl
-    wangle
-    zlib
-    zstd
-  ];
-
   meta = with lib; {
     description = "Facebook's branch of Apache Thrift";
     mainProgram = "thrift1";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 578fedfe4fd2..3f8f2b74de6c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9175,7 +9175,7 @@ with pkgs;
     autoreconfHook = buildPackages.autoreconfHook269;
   };
 
-  fbthrift = darwin.apple_sdk_11_0.callPackage ../development/libraries/fbthrift { };
+  fbthrift = callPackage ../development/libraries/fbthrift { };
 
   fb303 = darwin.apple_sdk_11_0.callPackage ../development/libraries/fb303 { };
 
