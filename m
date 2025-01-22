From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencv: fix protobuf support
Date: Wed, 22 Jan 2025 10:13:37 +0000
Message-ID: <375774.patch.c312f6f8187e@nixpkgs.nixlore.dev>
In-Reply-To: <375774@nixpkgs.nixlore.dev>
References: <375774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375774/commits/c312f6f8187eefb9c860bc54d1e508490f20c94a
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/opencv/opencv/blob/4.11.0/cmake/OpenCVFindProtobuf.cmake#L81

Only protobuf <= 22 will work with the current CXX standard version.
---
 pkgs/development/libraries/opencv/4.x.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index bd90e228fc3b..67658bb843a0 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -13,7 +13,7 @@
   glib,
   glog,
   gflags,
-  protobuf_29,
+  protobuf_21,
   config,
   ocl-icd,
   qimgv,
@@ -337,7 +337,7 @@ effectiveStdenv.mkDerivation {
       glib
       glog
       pcre2
-      protobuf_29
+      protobuf_21
       zlib
     ]
     ++ optionals enablePython [
@@ -471,6 +471,7 @@ effectiveStdenv.mkDerivation {
       (cmakeBool "OPENCV_GENERATE_PKGCONFIG" true)
       (cmakeBool "WITH_OPENMP" true)
       (cmakeBool "BUILD_PROTOBUF" false)
+      (cmakeBool "WITH_PROTOBUF" true)
       (cmakeBool "PROTOBUF_UPDATE_FILES" true)
       (cmakeBool "OPENCV_ENABLE_NONFREE" enableUnfree)
       (cmakeBool "BUILD_TESTS" runAccuracyTests)
