From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] mmseqs2: use system zstd
Date: Thu, 05 Dec 2024 10:50:26 +0000
Message-ID: <362040.patch.a603559dccdd@nixpkgs.nixlore.dev>
In-Reply-To: <362040@nixpkgs.nixlore.dev>
References: <362040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362040/commits/a603559dccdd16d5ff45997afabcc5158dbb7ebd
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/mmseqs2/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/science/biology/mmseqs2/default.nix b/pkgs/applications/science/biology/mmseqs2/default.nix
index 63e44645a813..331d436784c5 100644
--- a/pkgs/applications/science/biology/mmseqs2/default.nix
+++ b/pkgs/applications/science/biology/mmseqs2/default.nix
@@ -16,7 +16,12 @@
   openmp,
   zlib,
   bzip2,
+  pkgsStatic,
 }:
+let
+  # require static library, libzstd.a
+  inherit (pkgsStatic) zstd;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mmseqs2";
@@ -35,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
       xxd
       perl
       installShellFiles
+      zstd
     ]
     ++ lib.optionals cudaSupport [
       cudaPackages.cuda_nvcc
@@ -45,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "HAVE_AVX2" enableAvx2)
       (lib.cmakeBool "HAVE_SSE4_1" enableSse4_1)
       (lib.cmakeBool "HAVE_MPI" enableMpi)
+      (lib.cmakeBool "USE_SYSTEM_ZSTD" true)
     ]
     ++ lib.optionals cudaSupport [
       (lib.cmakeBool "ENABLE_CUDA" true)
