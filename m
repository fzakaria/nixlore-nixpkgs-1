From: "Firelight Flagboy" <firelight.flagboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmedge: Fix use supported llvm version by the project
Date: Tue, 08 Apr 2025 08:59:54 +0000
Message-ID: <397043.patch.5e71be4c387c@nixpkgs.nixlore.dev>
In-Reply-To: <397043@nixpkgs.nixlore.dev>
References: <397043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397043/commits/5e71be4c387c5299aaf311b653f021409db140eb
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to build this package build because the project use deprecated
`LLVMBuildNUWNeg` (that was deprecated between v17 and v19 of llvm).
The `0.14.1` state that it support the version 17 of `llvm`.

So I've fixed the build by using that stated version.
---
 pkgs/development/tools/wasmedge/default.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/wasmedge/default.nix b/pkgs/development/tools/wasmedge/default.nix
index d21ac338f34f..e416f563788f 100644
--- a/pkgs/development/tools/wasmedge/default.nix
+++ b/pkgs/development/tools/wasmedge/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  llvmPackages,
+  llvmPackages_17,
   boost,
   cmake,
   spdlog,
@@ -12,7 +12,18 @@
   testers,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  # The supported version is found in the changelog, the documentation does indicate a minimum version but not a maximum.
+  # The project is also using a `flake.nix` so we can retrieve the used llvm version with:
+  #
+  # ```shell
+  # nix eval --inputs-from .# nixpkgs#llvmPackages.libllvm.version
+  # ```
+  #
+  # > Where `.#` is the flake path were the repo `wasmedge` was cloned at the expected version.
+  llvmPackages = llvmPackages_17;
+in
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "wasmedge";
   version = "0.14.1";
 
