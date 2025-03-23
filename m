From: "Zach Mitchell" <zmitchell@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunshine: fix to detect CUDA libraries
Date: Sun, 23 Mar 2025 17:45:05 +0000
Message-ID: <392458.patch.7687b836c96a@nixpkgs.nixlore.dev>
In-Reply-To: <392458@nixpkgs.nixlore.dev>
References: <392458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392458/commits/7687b836c96a3e1d6b4ff7454fe5266185c16ca3
X-GitHub-Login: zmitchell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In nixpkgs#305891 it's reported that Sunshine no longer picks up CUDA
libraries necessary to encode via nvenc, which makes encoding much
slower. This fix is take from a comment that a maintainer recommended
someone upstream:
https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-2448635163
---
 pkgs/by-name/su/sunshine/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 0796df1e0bfd..9a79973dfe2f 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -94,6 +94,8 @@ stdenv'.mkDerivation rec {
     ]
     ++ lib.optionals cudaSupport [
       autoAddDriverRunpath
+      cudaPackages.cuda_nvcc
+      (lib.getDev cudaPackages.cuda_cudart)
     ];
 
   buildInputs =
