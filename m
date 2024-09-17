From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mujoco: format with nixpkgs
Date: Tue, 17 Sep 2024 05:41:16 +0000
Message-ID: <342456.patch.60aef2987ad3@nixpkgs.nixlore.dev>
In-Reply-To: <342456@nixpkgs.nixlore.dev>
References: <342456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342456/commits/60aef2987ad3c8ddaaabaff66ba225876bf7e466
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mujoco/package.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mu/mujoco/package.nix b/pkgs/by-name/mu/mujoco/package.nix
index 595043d4db25..416de20426cf 100644
--- a/pkgs/by-name/mu/mujoco/package.nix
+++ b/pkgs/by-name/mu/mujoco/package.nix
@@ -1,12 +1,13 @@
-{ cereal_1_3_2
-, cmake
-, fetchFromGitHub
-, fetchFromGitLab
-, glfw
-, glm
-, lib
-, spdlog
-, stdenv
+{
+  cereal_1_3_2,
+  cmake,
+  fetchFromGitHub,
+  fetchFromGitLab,
+  glfw,
+  glm,
+  lib,
+  spdlog,
+  stdenv,
 }:
 
 let
@@ -127,7 +128,8 @@ let
 
   };
 
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   pname = "mujoco";
   version = "3.2.3";
 
@@ -175,7 +177,9 @@ in stdenv.mkDerivation rec {
     ln -s ${pin.marchingcubecpp} build/_deps/marchingcubecpp-src
   '';
 
-  passthru.pin = { inherit (pin) lodepng eigen3 abseil-cpp; };
+  passthru.pin = {
+    inherit (pin) lodepng eigen3 abseil-cpp;
+  };
 
   meta = {
     description = "Multi-Joint dynamics with Contact. A general purpose physics simulator";
