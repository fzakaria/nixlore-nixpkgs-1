From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] fbthrift: format with `nixfmt-rfc-style`
Date: Fri, 15 Nov 2024 16:38:52 +0000
Message-ID: <356219.patch.1848967c016e@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/1848967c016e020021deaf18efd54ca8ccbc5f20
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/fbthrift/default.nix            | 54 ++++++++++---------
 1 file changed, 30 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/libraries/fbthrift/default.nix b/pkgs/development/libraries/fbthrift/default.nix
index ad0173b458b4..b150283bb1cb 100644
--- a/pkgs/development/libraries/fbthrift/default.nix
+++ b/pkgs/development/libraries/fbthrift/default.nix
@@ -1,21 +1,22 @@
-{ stdenv
-, fetchFromGitHub
-, cmake
-, bison
-, libevent
-, double-conversion
-, fizz
-, flex
-, folly
-, glog
-, gflags
-, libiberty
-, mvfst
-, openssl
-, lib
-, wangle
-, zlib
-, zstd
+{
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  bison,
+  libevent,
+  double-conversion,
+  fizz,
+  flex,
+  folly,
+  glog,
+  gflags,
+  libiberty,
+  mvfst,
+  openssl,
+  lib,
+  wangle,
+  zlib,
+  zstd,
 }:
 
 stdenv.mkDerivation rec {
@@ -35,11 +36,13 @@ stdenv.mkDerivation rec {
     flex
   ];
 
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=${if stdenv.hostPlatform.isDarwin then "OFF" else "ON"}"
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DCMAKE_OSX_DEPLOYMENT_TARGET=10.14" # For aligned allocation
-  ];
+  cmakeFlags =
+    [
+      "-DBUILD_SHARED_LIBS=${if stdenv.hostPlatform.isDarwin then "OFF" else "ON"}"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-DCMAKE_OSX_DEPLOYMENT_TARGET=10.14" # For aligned allocation
+    ];
 
   buildInputs = [
     double-conversion
@@ -62,6 +65,9 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/facebook/fbthrift";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ pierreis kylesferrazza ];
+    maintainers = with maintainers; [
+      pierreis
+      kylesferrazza
+    ];
   };
 }
