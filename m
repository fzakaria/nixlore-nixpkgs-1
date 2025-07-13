From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.torch: Disable duplicate openmp inclusion
Date: Sun, 13 Jul 2025 17:57:38 +0000
Message-ID: <424873.patch.0db0c04000d1@nixpkgs.nixlore.dev>
In-Reply-To: <424873@nixpkgs.nixlore.dev>
References: <424873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424873/commits/0db0c04000d194b8079aac51ed1911bcf0f82171
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/source/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index b6ac1e57523e..5e16b0284c76 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -526,7 +526,9 @@ buildPythonPackage rec {
     blas
     blas.provider
   ]
-  ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ]
+  # Including openmp leads to two copies being used. This segfaults on ARM.
+  # https://github.com/pytorch/pytorch/issues/149201#issuecomment-2776842320
+  # ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ]
   ++ lib.optionals cudaSupport (
     with cudaPackages;
     [
