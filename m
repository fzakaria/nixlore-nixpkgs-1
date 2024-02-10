From: "Martin Schwaighofer" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/33] rocmPackages: add git to composable_kernel build
Date: Sat, 10 Feb 2024 19:14:00 +0000
Message-ID: <287846.patch.fee0f69855c7@nixpkgs.nixlore.dev>
In-Reply-To: <287846@nixpkgs.nixlore.dev>
References: <287846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287846/commits/fee0f69855c725f242be48d4bd332c4fee076bc8
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build still fails, but it fails later.
---
 pkgs/development/rocm-modules/6/composable_kernel/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/composable_kernel/default.nix b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
index 58bd94f2955d..37c32ac2cecd 100644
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
