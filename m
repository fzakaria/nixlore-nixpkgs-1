From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybind11-protobuf: unbreak
Date: Tue, 06 May 2025 19:00:33 +0000
Message-ID: <404719.patch.b5cc0da768d2@nixpkgs.nixlore.dev>
In-Reply-To: <404719@nixpkgs.nixlore.dev>
References: <404719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404719/commits/b5cc0da768d2e95da5d9ba9bacdeb3f83ec9b4d9
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/or-tools/package.nix                          | 2 +-
 pkgs/development/python-modules/pybind11-protobuf/default.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/or/or-tools/package.nix b/pkgs/by-name/or/or-tools/package.nix
index 4b354c66fd6d..f391bafc6492 100644
--- a/pkgs/by-name/or/or-tools/package.nix
+++ b/pkgs/by-name/or/or-tools/package.nix
@@ -28,7 +28,7 @@ let
   abseil-cpp = abseil-cpp_202407;
   protobuf = protobuf_29.override { inherit abseil-cpp; };
   python-protobuf = python3.pkgs.protobuf5.override { inherit protobuf; };
-  pybind11-protobuf = python3.pkgs.pybind11-protobuf.override { inherit protobuf; };
+  pybind11-protobuf = python3.pkgs.pybind11-protobuf.override { protobuf_29 = protobuf; };
 
 in
 stdenv.mkDerivation (finalAttrs: {
diff --git a/pkgs/development/python-modules/pybind11-protobuf/default.nix b/pkgs/development/python-modules/pybind11-protobuf/default.nix
index 60318f12f221..99dcb8e5bc45 100644
--- a/pkgs/development/python-modules/pybind11-protobuf/default.nix
+++ b/pkgs/development/python-modules/pybind11-protobuf/default.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   cmake,
   abseil-cpp,
-  protobuf,
+  protobuf_29,
   pybind11,
   zlib,
 }:
@@ -32,7 +32,7 @@ buildPythonPackage {
 
   buildInputs = [
     abseil-cpp
-    protobuf
+    protobuf_29
     pybind11
     zlib
   ];
