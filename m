From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] capnproto: support LLVM, tidy compilation flags, support debuginfo
Date: Sun, 19 Jan 2025 11:45:02 +0000
Message-ID: <375030.patch.e671f1d63d0b@nixpkgs.nixlore.dev>
In-Reply-To: <375030@nixpkgs.nixlore.dev>
References: <375030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375030/commits/e671f1d63d0bbc17dbd4e6db72d7dd785257d17a
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Lix team will take maintainership on this one as we are critically
dependent on the Cap'n'Proto runtime.

Change-Id: Iee99f88fa73540ea91a2ba2825fba1e0b8969a07
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/by-name/ca/capnproto/package.nix | 31 +++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/capnproto/package.nix b/pkgs/by-name/ca/capnproto/package.nix
index c32231997e7d..355dda000c66 100644
--- a/pkgs/by-name/ca/capnproto/package.nix
+++ b/pkgs/by-name/ca/capnproto/package.nix
@@ -2,11 +2,25 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  binutils,
   cmake,
   openssl,
   zlib,
 }:
-
+let
+  # HACK: work around https://github.com/NixOS/nixpkgs/issues/177129
+  # Though this is an issue between Clang and GCC,
+  # so it may not get fixed anytime soon...
+  empty-libgcc_eh = stdenv.mkDerivation {
+    pname = "empty-libgcc_eh";
+    version = "0";
+    dontUnpack = true;
+    installPhase = ''
+      mkdir -p "$out"/lib
+      "${binutils}"/bin/ar r "$out"/lib/libgcc_eh.a
+    '';
+  };
+in
 stdenv.mkDerivation rec {
   pname = "capnproto";
   version = "1.0.2";
@@ -23,8 +37,21 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [
     openssl
     zlib
+  ] ++ lib.optional (stdenv.cc.isClang && stdenv.targetPlatform.isStatic) empty-libgcc_eh;
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    # Take optimization flags from CXXFLAGS rather than cmake injecting them
+    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "None")
   ];
 
+  env = {
+    # Required to build the coroutine library
+    CXXFLAGS = "-std=c++20";
+  };
+
+  separateDebugInfo = true;
+
   meta = with lib; {
     homepage = "https://capnproto.org/";
     description = "Cap'n Proto cerealization protocol";
@@ -35,6 +62,6 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.mit;
     platforms = platforms.all;
-    maintainers = [ ];
+    maintainers = lib.teams.lix.members;
   };
 }
