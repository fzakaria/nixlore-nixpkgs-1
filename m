From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] rocmPackages.aotriton: 0.8.2b -> 0.9.2b
Date: Tue, 17 Jun 2025 11:54:33 +0000
Message-ID: <417514.patch.fc504e8f8423@nixpkgs.nixlore.dev>
In-Reply-To: <417514@nixpkgs.nixlore.dev>
References: <417514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417514/commits/fc504e8f8423fb0cf2327f0f696cc5c9400a3a57
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9810b7ac3ac9daad973632cbfc0c7f13f0e95cdf)
---
 pkgs/development/rocm-modules/6/aotriton/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/aotriton/default.nix b/pkgs/development/rocm-modules/6/aotriton/default.nix
index b6b543084e77..a7e58f2952c0 100644
--- a/pkgs/development/rocm-modules/6/aotriton/default.nix
+++ b/pkgs/development/rocm-modules/6/aotriton/default.nix
@@ -57,17 +57,18 @@ stdenv.mkDerivation (
     gpuTargets' = lib.concatStringsSep ";" gpuTargets;
     compiler = "amdclang++";
     cFlags = "-O3 -DNDEBUG";
+    cxxFlags = "${cFlags} -Wno-c++11-narrowing";
     triton-llvm' = triton-llvm;
   in
   {
     pname = "aotriton";
-    version = "0.8.2b";
+    version = "0.9.2b";
 
     src = fetchFromGitHub {
       owner = "ROCm";
       repo = "aotriton";
       rev = "${finalAttrs.version}";
-      hash = "sha256-gSzGYWfyUNLyzqpu3BM8rjFFL7cRVZ+w9L5pnh9QGz4=";
+      hash = "sha256-1Cf0olD3zRg9JESD6s/WaGifm3kfD12VUvjTZHpmGAE=";
       fetchSubmodules = true;
     };
     env.CXX = compiler;
@@ -152,10 +153,13 @@ stdenv.mkDerivation (
       substituteInPlace third_party/triton/python/setup.py \
         --replace-fail "from distutils.command.clean import clean" "import setuptools;from distutils.command.clean import clean" \
         --replace-fail 'system == "Linux"' 'False'
+      # Fix 'ld: error: unable to insert .comment after .comment'
+      substituteInPlace v2python/ld_script.py \
+        --replace-fail 'INSERT AFTER .comment;' ""
 
       cmakeFlagsArray+=(
         '-DCMAKE_C_FLAGS_RELEASE=${cFlags}'
-        '-DCMAKE_CXX_FLAGS_RELEASE=${cFlags}'
+        '-DCMAKE_CXX_FLAGS_RELEASE=${cxxFlags}'
       )
       prependToVar cmakeFlags "-GNinja"
       mkdir -p /build/tmp-home
