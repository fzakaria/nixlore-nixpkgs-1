From: "Martin Schwaighofer" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] rocmPackages: add git to composable_kernel build
Date: Fri, 16 Feb 2024 02:05:57 +0000
Message-ID: <289187.patch.8f3608b53c40@nixpkgs.nixlore.dev>
In-Reply-To: <289187@nixpkgs.nixlore.dev>
References: <289187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289187/commits/8f3608b53c40bf5321440b507c9adea7ec515c17
X-GitHub-Login: ScatteredRay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build still fails, but it fails later.
---
 pkgs/development/rocm-modules/6/composable_kernel/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/composable_kernel/default.nix b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
index ec6231f10f5e..fef35d18b723 100644
--- a/pkgs/development/rocm-modules/6/composable_kernel/default.nix
+++ b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
@@ -7,6 +7,7 @@
 , clr
 , openmp
 , clang-tools-extra
+, git
 , gtest
 , buildTests ? false
 , buildExamples ? false
@@ -33,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    git
     cmake
     rocm-cmake
     clr
