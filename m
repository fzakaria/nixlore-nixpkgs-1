From: "Teofil Bodea" <teofil.bodea@tum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cudaPackages_12.nsight_systems: fix autoPatchelf errors
Date: Tue, 12 Nov 2024 16:59:16 +0000
Message-ID: <355470.patch.c5a3da688ac5@nixpkgs.nixlore.dev>
In-Reply-To: <355470@nixpkgs.nixlore.dev>
References: <355470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355470/commits/c5a3da688ac5dfa2e36c6fb1f44e50354a444cd5
X-GitHub-Login: Teofil98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a patch-version of boost hard-coded for a particular release
---
 pkgs/development/cuda-modules/generic-builders/manifest.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
index 26f4f1b972ae..df44845ed265 100644
--- a/pkgs/development/cuda-modules/generic-builders/manifest.nix
+++ b/pkgs/development/cuda-modules/generic-builders/manifest.nix
@@ -25,6 +25,8 @@
   # See ./modules/generic/manifests/feature/release.nix
   featureRelease,
   cudaMajorMinorVersion,
+  boost178,
+  e2fsprogs,
 }:
 let
   inherit (lib)
@@ -216,6 +218,8 @@ backendStdenv.mkDerivation (finalAttrs: {
     # nvcc forces us to use an older gcc
     # NB: We don't actually know if this is the right thing to do
     (lib.getLib stdenv.cc.cc)
+    boost178
+    e2fsprogs
   ];
 
   # Picked up by autoPatchelf
@@ -287,6 +291,7 @@ backendStdenv.mkDerivation (finalAttrs: {
   autoPatchelfIgnoreMissingDeps = [
     "libcuda.so"
     "libcuda.so.*"
+    "libQtPropertyBrowser.so"
   ];
 
   # _multioutPropagateDev() currently expects a space-separated string rather than an array
