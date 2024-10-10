From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nfs-ganesha: build man pages
Date: Thu, 10 Oct 2024 19:40:24 +0000
Message-ID: <347791.patch.e5b88700efc6@nixpkgs.nixlore.dev>
In-Reply-To: <347791@nixpkgs.nixlore.dev>
References: <347791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347791/commits/e5b88700efc6465eba0b2398cf1e9ec6dc7f8aee
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nfs-ganesha/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nfs-ganesha/default.nix b/pkgs/servers/nfs-ganesha/default.nix
index 82f9eca8d88d..5531a2f1b583 100644
--- a/pkgs/servers/nfs-ganesha/default.nix
+++ b/pkgs/servers/nfs-ganesha/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, pkg-config
+{ lib, stdenv, fetchFromGitHub, cmake, pkg-config, sphinx
 , krb5, xfsprogs, jemalloc, dbus, libcap
 , ntirpc, liburcu, bison, flex, nfs-utils, acl
 } :
@@ -6,7 +6,7 @@
 stdenv.mkDerivation rec {
   pname = "nfs-ganesha";
   version = "6.1";
-  outputs = [ "out" "tools" ];
+  outputs = [ "out" "man" "tools" ];
 
   src = fetchFromGitHub {
     owner = "nfs-ganesha";
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
     "-DENABLE_VFS_POSIX_ACL=ON"
     "-DUSE_ACL_MAPPING=ON"
     "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"
+    "-DUSE_MAN_PAGE=ON"
   ];
 
   nativeBuildInputs = [
@@ -30,6 +31,7 @@ stdenv.mkDerivation rec {
     pkg-config
     bison
     flex
+    sphinx
   ];
 
   buildInputs = [
@@ -63,6 +65,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     license = licenses.lgpl3Plus;
     mainProgram = "ganesha.nfsd";
-    outputsToInstall = [ "out" "tools" ];
+    outputsToInstall = [ "out" "man" "tools" ];
   };
 }
