From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/54] encfs: fix build with CMake 4
Date: Sat, 29 Mar 2025 22:09:45 +0000
Message-ID: <394444.patch.6c5697be9012@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/6c5697be90125b7a03f00ee75855500f065701a4
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecated upstream; won’t be fixed there.

Co-authored-by: K900 <me@0upti.me>
---
 pkgs/tools/filesystems/encfs/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/filesystems/encfs/default.nix b/pkgs/tools/filesystems/encfs/default.nix
index dcc80c0acca7..7d43131ea403 100644
--- a/pkgs/tools/filesystems/encfs/default.nix
+++ b/pkgs/tools/filesystems/encfs/default.nix
@@ -10,6 +10,7 @@
   fuse,
   openssl,
   tinyxml2,
+  gtest,
 }:
 
 stdenv.mkDerivation rec {
@@ -36,6 +37,7 @@ stdenv.mkDerivation rec {
     fuse
     openssl
     tinyxml2
+    gtest
   ];
   nativeBuildInputs = [
     cmake
@@ -49,6 +51,12 @@ stdenv.mkDerivation rec {
     "-DUSE_INTERNAL_TINYXML=OFF"
     "-DBUILD_SHARED_LIBS=ON"
     "-DINSTALL_LIBENCFS=ON"
+
+    # Fix the build with CMake 4.
+    #
+    # Upstream is deprecated, so it won’t be fixed there. We should
+    # probably phase this package out.
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
   ];
 
   meta = with lib; {
