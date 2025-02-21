From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] opencl-clhpp: build tests and examples
Date: Fri, 21 Feb 2025 21:59:23 +0000
Message-ID: <384056.patch.3bcb7247bd10@nixpkgs.nixlore.dev>
In-Reply-To: <384056@nixpkgs.nixlore.dev>
References: <384056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384056/commits/3bcb7247bd1026fd2822595485d39581255774aa
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should ensure that headers stay compatible and nothing breaks
quietly.
---
 pkgs/by-name/op/opencl-clhpp/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/opencl-clhpp/package.nix b/pkgs/by-name/op/opencl-clhpp/package.nix
index 0e4c23163b50..b71c7d8fc13b 100644
--- a/pkgs/by-name/op/opencl-clhpp/package.nix
+++ b/pkgs/by-name/op/opencl-clhpp/package.nix
@@ -4,18 +4,21 @@
   fetchFromGitHub,
   cmake,
   python3,
+  ruby,
   opencl-headers,
+  khronos-ocl-icd-loader,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "opencl-clhpp";
   version = "2024.10.24";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "OpenCL-CLHPP";
-    rev = "v${version}";
-    sha256 = "sha256-b5f2qFJqLdGEMGnaUY8JmWj2vjZscwLua4FhgC4YP+k=";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    sha256 = "sha256-3RVZJIt03pRmjrPa9q6h6uqFCuTnxvEqjUGUmdwybbY=";
   };
 
   nativeBuildInputs = [
@@ -27,9 +30,13 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  doCheck = true;
+  checkInputs = [ khronos-ocl-icd-loader ];
+  nativeCheckInputs = [ ruby ];
+
   cmakeFlags = [
-    "-DBUILD_EXAMPLES=OFF"
-    "-DBUILD_TESTS=OFF"
+    (lib.cmakeBool "OPENCL_CLHPP_BUILD_TESTING" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "BUILD_EXAMPLES" finalAttrs.finalPackage.doCheck)
   ];
 
   meta = {
@@ -39,4 +46,4 @@ stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.xokdvium ];
     platforms = lib.platforms.unix;
   };
-}
+})
