From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kompute: 0.8.1 -> 0.9.0
Date: Tue, 24 Dec 2024 10:49:55 +0000
Message-ID: <367877.patch.e80b4073bf3d@nixpkgs.nixlore.dev>
In-Reply-To: <367877@nixpkgs.nixlore.dev>
References: <367877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367877/commits/e80b4073bf3dd8179c3fea08c57092bd6a411e77
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/kompute/default.nix | 26 +++++++------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/libraries/kompute/default.nix b/pkgs/development/libraries/kompute/default.nix
index 363916656041..47a7c30402cf 100644
--- a/pkgs/development/libraries/kompute/default.nix
+++ b/pkgs/development/libraries/kompute/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   vulkan-headers,
   vulkan-loader,
@@ -13,39 +12,34 @@
 
 stdenv.mkDerivation rec {
   pname = "kompute";
-  version = "0.8.1";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "KomputeProject";
     repo = "kompute";
     rev = "v${version}";
-    sha256 = "sha256-OkVGYh8QrD7JNqWFBLrDTYlk6IYHdvt4i7UtC4sQTzo=";
+    hash = "sha256-cf9Ef85R+VKao286+WHLgBWUqgwvuRocgeCzVJOGbdc=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/KomputeProject/kompute/commit/9a791b161dd58ca927fe090f65fa2b0e5e85e7ca.diff";
-      sha256 = "OtFTN8sgPlyiMmVzUnqzCkVMKj6DWxbCXtYwkRdEprY=";
-    })
-    (fetchpatch {
-      name = "enum-class-fix-for-fmt-8-x.patch";
-      url = "https://github.com/KomputeProject/kompute/commit/f731f2e55c7aaaa804111106c3e469f9a642d4eb.patch";
-      sha256 = "sha256-scTCYqkgKQnH27xzuY4FVbiwRuwBvChmLPPU7ZUrrL0=";
-    })
-  ];
-
   cmakeFlags = [
     "-DKOMPUTE_OPT_INSTALL=1"
     "-DRELEASE=1"
     "-DKOMPUTE_ENABLE_SPDLOG=1"
+    # Build everything from source
+    "-DKOMPUTE_OPT_BUILD_SHADERS=1"
+    "-DKOMPUTE_OPT_USE_BUILT_IN_VULKAN_HEADER=0"
+    "-DKOMPUTE_OPT_USE_BUILT_IN_FMT=0"
+    # No GPU in the builder environment
+    "-DKOMPUTE_OPT_DISABLE_VULKAN_VERSION_CHECK=1"
   ];
 
   nativeBuildInputs = [
     cmake
     ninja
   ];
-  buildInputs = [ fmt ];
+
   propagatedBuildInputs = [
+    fmt
     glslang
     vulkan-headers
     vulkan-loader
