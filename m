From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amdvlk: 2023.Q4.2 -> 2024.Q1.1
Date: Thu, 01 Feb 2024 19:16:28 +0000
Message-ID: <285611.patch.463b692ac42a@nixpkgs.nixlore.dev>
In-Reply-To: <285611@nixpkgs.nixlore.dev>
References: <285611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285611/commits/463b692ac42a7d737dbc2267dc105a1c32c5d141
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GPUOpen-Drivers/AMDVLK/releases/tag/v-2024.Q1.1
---
 pkgs/development/libraries/amdvlk/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
index 74e4958671c7..60875839871f 100644
--- a/pkgs/development/libraries/amdvlk/default.nix
+++ b/pkgs/development/libraries/amdvlk/default.nix
@@ -25,13 +25,13 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "amdvlk";
-  version = "2023.Q4.2";
+  version = "2024.Q1.1";
 
   src = fetchRepoProject {
     name = "${pname}-src";
     manifest = "https://github.com/GPUOpen-Drivers/AMDVLK.git";
     rev = "refs/tags/v-${version}";
-    sha256 = "CmlFqHxP6WM4b/MnXbRhd2TvV3qhMiC6rHrn/SHtRdc=";
+    sha256 = "hjmu+68wgSu2+3POJ+sJq2fJGkKU+PjGaECNbcZaQas=";
   };
 
   buildInputs = [
@@ -59,7 +59,9 @@ in stdenv.mkDerivation rec {
     perl
     pkg-config
     python3
-  ];
+  ] ++ (with python3.pkgs; [
+    jinja2
+  ]);
 
   rpath = lib.makeLibraryPath [
     libdrm
