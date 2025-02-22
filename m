From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/28] rocmPackages_6.hipblas: correct hipblas-common library type
Date: Sat, 22 Feb 2025 05:55:55 +0000
Message-ID: <384159.patch.2d2401eaaf02@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/2d2401eaaf02dfd81713d001a7d6175d4990fce7
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 pkgs/development/rocm-modules/6/hipblas/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/hipblas/default.nix b/pkgs/development/rocm-modules/6/hipblas/default.nix
index 128d019f287d..7c1b75be78d1 100644
--- a/pkgs/development/rocm-modules/6/hipblas/default.nix
+++ b/pkgs/development/rocm-modules/6/hipblas/default.nix
@@ -55,6 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/ROCm/hipBLAS/commit/54220fdaebf0fb4fd0921ee9e418ace5b143ec8f.patch";
       hash = "sha256-MFEhv8Bkrd2zD0FFIDg9oJzO7ztdyMAF+R9oYA0rmwQ=";
     })
+    (fetchpatch {
+      name = "correct-hipblas-common-library-type.patch";
+      url = "https://github.com/ROCm/hipBLAS/commit/de9dcda7391766761f50258da5e7bfe9bc5caec8.patch";
+      hash = "sha256-5OSa2fkvOole0LAq+vT8KpT8433m4judsfr9Yeyvn4Q=";
+    })
   ];
 
   postPatch = ''
