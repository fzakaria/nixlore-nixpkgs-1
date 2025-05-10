From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] fixup! cudaLib: init
Date: Sat, 10 May 2025 01:33:37 +0000
Message-ID: <405751.patch.b0f36d530d18@nixpkgs.nixlore.dev>
In-Reply-To: <405751@nixpkgs.nixlore.dev>
References: <405751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405751/commits/b0f36d530d18052156c98ad3bf301a29f9889568
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/lib/default.nix | 4 +++-
 pkgs/top-level/all-packages.nix               | 2 +-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/lib/default.nix b/pkgs/development/cuda-modules/lib/default.nix
index f4fe330df401..ca4e7fdc3e46 100644
--- a/pkgs/development/cuda-modules/lib/default.nix
+++ b/pkgs/development/cuda-modules/lib/default.nix
@@ -1,4 +1,6 @@
-{ lib }:
+let
+  lib = import ../../../../lib;
+in
 lib.fixedPoints.makeExtensible (final: {
   data = import ./data.nix {
     inherit lib;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae7bdd29b3c1..ac2bde4fa2bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2732,7 +2732,7 @@ with pkgs;
 
   cron = isc-cron;
 
-  cudaLib = import ../development/cuda-modules/lib { inherit lib; };
+  cudaLib = import ../development/cuda-modules/lib;
 
   cudaPackages_11_0 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.0"; };
   cudaPackages_11_1 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.1"; };
