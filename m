From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] WIP: faiss: add passthru.test.hasCudaObjects
Date: Sun, 27 Oct 2024 15:02:36 +0000
Message-ID: <351679.patch.f3a5c16cec1c@nixpkgs.nixlore.dev>
In-Reply-To: <351679@nixpkgs.nixlore.dev>
References: <351679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351679/commits/f3a5c16cec1cbef67bc4d785b0c837d9ce05d97b
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/faiss/default.nix           | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index 750735ba6786..74feb1fcc4fb 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -41,7 +41,7 @@ let
     (cudaPackages.cuda_profiler_api or cudaPackages.cuda_nvprof)
   ];
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   inherit pname version;
 
   outputs = [ "out" ] ++ lib.optionals pythonSupport [ "dist" ];
@@ -107,6 +107,12 @@ stdenv.mkDerivation {
 
   passthru = {
     inherit cudaSupport cudaPackages pythonSupport;
+
+    tests = lib.optionalAttrs cudaSupport {
+      hasCudaObjects = cudaPackages.hasCudaObjects {
+        package = finalAttrs.finalPackage;
+      };
+    };
   };
 
   meta = {
@@ -117,4 +123,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ SomeoneSerge ];
   };
-}
+})
