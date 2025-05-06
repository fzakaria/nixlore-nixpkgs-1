From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] or-tools: Restore abseil-cpp and protobuf pins to fix build failure
Date: Tue, 06 May 2025 18:17:15 +0000
Message-ID: <404701.patch.c42e6f349e2d@nixpkgs.nixlore.dev>
In-Reply-To: <404701@nixpkgs.nixlore.dev>
References: <404701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404701/commits/c42e6f349e2da7e80eca2c8c195da9da09bc9c36
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/or/or-tools/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index 7e01246887bd..4b354c66fd6d 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -1,5 +1,5 @@
 {
-  abseil-cpp,
+  abseil-cpp_202407,
   bzip2,
   cbc,
   cmake,
@@ -11,7 +11,7 @@
   highs,
   lib,
   pkg-config,
-  protobuf,
+  protobuf_29,
   python3,
   re2,
   stdenv,
@@ -20,6 +20,17 @@
   zlib,
 }:
 
+let
+  # OR-Tools strictly requires specific versions of abseil-cpp and
+  # protobuf. Do not un-pin these, even if you're upgrading them to
+  # what might happen to be the latest version at the current moment;
+  # future upgrades *will* break the build.
+  abseil-cpp = abseil-cpp_202407;
+  protobuf = protobuf_29.override { inherit abseil-cpp; };
+  python-protobuf = python3.pkgs.protobuf5.override { inherit protobuf; };
+  pybind11-protobuf = python3.pkgs.pybind11-protobuf.override { inherit protobuf; };
+
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "or-tools";
   version = "9.12";
@@ -104,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3.pkgs.absl-py
     python3.pkgs.pybind11
     python3.pkgs.pybind11-abseil
-    python3.pkgs.pybind11-protobuf
+    pybind11-protobuf
     python3.pkgs.pytest
     python3.pkgs.scipy
     python3.pkgs.setuptools
@@ -116,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
     abseil-cpp
     highs
     protobuf
-    python3.pkgs.protobuf
+    python-protobuf
     python3.pkgs.immutabledict
     python3.pkgs.numpy
     python3.pkgs.pandas
