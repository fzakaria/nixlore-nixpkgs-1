From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/54] libebur128: fix build with CMake 4
Date: Sat, 29 Mar 2025 22:09:50 +0000
Message-ID: <394444.patch.46a129b0a92a@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/46a129b0a92ac80b38d6f5872ff0fe3d8ea3bb49
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: K900 <me@0upti.me>
---
 pkgs/by-name/li/libebur128/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/li/libebur128/package.nix b/pkgs/by-name/li/libebur128/package.nix
index c99256063037..283d0dd432d3 100644
--- a/pkgs/by-name/li/libebur128/package.nix
+++ b/pkgs/by-name/li/libebur128/package.nix
@@ -28,6 +28,20 @@ stdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace ebur128/libebur128.pc.cmake \
       --replace '$'{prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@
+  ''
+  # Fix the build with CMake 4.
+  #
+  # See:
+  #
+  # * <https://github.com/jiixyj/libebur128/issues/134>
+  # * <https://github.com/jiixyj/libebur128/pull/135>
+  + ''
+    for file in CMakeLists.txt test/CMakeLists.txt; do
+      substituteInPlace "$file" \
+        --replace-fail \
+          'cmake_minimum_required(VERSION 2.8.12' \
+          'cmake_minimum_required(VERSION 3.10'
+    done
   '';
 
   meta = with lib; {
