From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] saunafs: fix build
Date: Thu, 21 Mar 2024 19:58:03 +0000
Message-ID: <297811.patch.e680445537ee@nixpkgs.nixlore.dev>
In-Reply-To: <297811@nixpkgs.nixlore.dev>
References: <297811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297811/commits/e680445537ee96ab9935294d3eed9c996e3314d3
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saunafs/package.nix | 54 +++++++++++++++++++++++++----
 1 file changed, 48 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sa/saunafs/package.nix b/pkgs/by-name/sa/saunafs/package.nix
index 726fd7754105..0803bf438973 100644
--- a/pkgs/by-name/sa/saunafs/package.nix
+++ b/pkgs/by-name/sa/saunafs/package.nix
@@ -1,11 +1,25 @@
 {
   lib,
-  stdenv,
+  gcc11Stdenv,
   fetchFromGitHub,
   cmake,
+  pkg-config,
+  acl,
+  boost175,
+  bzip2,
+  db,
+  fmt_10,
+  fuse3,
+  judy,
+  linux-pam,
+  spdlog,
+  xz,
+  yaml-cpp,
+  zlib,
+  zstd,
 }:
 
-stdenv.mkDerivation rec {
+gcc11Stdenv.mkDerivation rec {
   pname = "saunafs";
   version = "4.0.1";
 
@@ -18,15 +32,43 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    (boost175.override { stdenv = gcc11Stdenv; })
+    (yaml-cpp.override { stdenv = gcc11Stdenv; })
+    acl
+    bzip2
+    db
+    fmt_10
+    fuse3
+    judy
+    linux-pam
+    spdlog
+    xz
+    zlib
+    zstd
+  ];
+
+  cmakeFlags = [
+    "-DENABLE_CLIENT_LIB=ON"
+    "-DENABLE_NFS_GANESHA=OFF"
+    "-DENABLE_WERROR=ON"
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DENABLE_CCACHE=OFF"
   ];
 
   meta = with lib; {
-    description = "A distributed POSIX file system";
-    homepage = "https://github.com/leil-io/saunafs";
+    description = "A distributed POSIX file system inspired by Google File System";
+    homepage = "https://saunafs.com";
     changelog = "https://github.com/leil-io/saunafs/blob/${src.rev}/NEWS";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ _0x4A6F ];
+    maintainers = with maintainers; [
+      _0x4A6F
+      cheriimoya
+    ];
     mainProgram = "saunafs";
-    platforms = platforms.all;
+    platforms = platforms.linux;
   };
 }
