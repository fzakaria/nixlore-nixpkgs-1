From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] adaptivecpp: remove rec
Date: Sun, 01 Dec 2024 22:22:46 +0000
Message-ID: <360893.patch.805881f23711@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893/commits/805881f237113be026d845d2cda6ebff0b5c686e
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/adaptivecpp/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/adaptivecpp/default.nix b/pkgs/development/compilers/adaptivecpp/default.nix
index b06cf412b7e9..971a42ab4366 100644
--- a/pkgs/development/compilers/adaptivecpp/default.nix
+++ b/pkgs/development/compilers/adaptivecpp/default.nix
@@ -24,14 +24,14 @@ let
   llvmPackages = llvmPackages_17;
   lld = lld_17;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "adaptivecpp";
   version = "24.06.0";
 
   src = fetchFromGitHub {
     owner = "AdaptiveCpp";
     repo = "AdaptiveCpp";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-TPa2DT66bGQ9VfSXaFUDuE5ng5x5fiLC2bqQ+ZVo9LQ=";
   };
 
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
       (lib.cmakeBool "WITH_CUDA_BACKEND" cudaSupport)
       (lib.cmakeBool "WITH_ROCM_BACKEND" rocmSupport)
     ]
-    ++ lib.optionals (lib.versionAtLeast version "24") [
+    ++ lib.optionals (lib.versionAtLeast finalAttrs.version "24") [
       (lib.cmakeBool "WITH_OPENCL_BACKEND" openclSupport)
     ];
 
@@ -100,4 +100,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ yboettcher ];
     license = licenses.bsd2;
   };
-}
+})
