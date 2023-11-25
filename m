From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] llvmPackages_{6,7,8,9,10}.openmp: mark as broken on aarch64-darwin
Date: Sat, 25 Nov 2023 11:10:40 +0000
Message-ID: <269846.patch.88ab14406178@nixpkgs.nixlore.dev>
In-Reply-To: <269846@nixpkgs.nixlore.dev>
References: <269846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269846/commits/88ab14406178bb603d38f8c4cd5b8fb6d7533346
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM 6, 7, 8, 9 and 10 are too old versions to be fixed, if you care about it, please send a PR.

LLVM 10: https://hydra.nixos.org/build/241929962/nixlog/2/tail
LLVM 9: https://hydra.nixos.org/build/241897287/nixlog/2/tail
LLVM 8: https://hydra.nixos.org/build/241929011/nixlog/2/tail
LLVM 7: https://hydra.nixos.org/build/241895304/nixlog/2/tail
LLVM 6: https://hydra.nixos.org/build/241891070/nixlog/2/tail
---
 pkgs/development/compilers/llvm/10/openmp/default.nix | 2 ++
 pkgs/development/compilers/llvm/6/openmp/default.nix  | 2 ++
 pkgs/development/compilers/llvm/7/openmp/default.nix  | 2 ++
 pkgs/development/compilers/llvm/8/openmp/default.nix  | 2 ++
 pkgs/development/compilers/llvm/9/openmp/default.nix  | 2 ++
 5 files changed, 10 insertions(+)

diff --git a/pkgs/development/compilers/llvm/10/openmp/default.nix b/pkgs/development/compilers/llvm/10/openmp/default.nix
index 012f882e5871..8d829ca41a7b 100644
--- a/pkgs/development/compilers/llvm/10/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/10/openmp/default.nix
@@ -33,5 +33,7 @@ stdenv.mkDerivation rec {
     # "All of the code is dual licensed under the MIT license and the UIUC
     # License (a BSD-like license)":
     license = with lib.licenses; [ mit ncsa ];
+    # Broken on aarch64-darwin.
+    broken = (llvm_meta.broken or false) || (stdenv.isAarch64 && stdenv.isDarwin);
   };
 }
diff --git a/pkgs/development/compilers/llvm/6/openmp/default.nix b/pkgs/development/compilers/llvm/6/openmp/default.nix
index fa07c650970f..cc7320be61ec 100644
--- a/pkgs/development/compilers/llvm/6/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/6/openmp/default.nix
@@ -33,5 +33,7 @@ stdenv.mkDerivation {
     # "All of the code is dual licensed under the MIT license and the UIUC
     # License (a BSD-like license)":
     license = with lib.licenses; [ mit ncsa ];
+    # Broken on aarch64-darwin.
+    broken = (llvm_meta.broken or false) || (stdenv.isAarch64 && stdenv.isDarwin);
   };
 }
diff --git a/pkgs/development/compilers/llvm/7/openmp/default.nix b/pkgs/development/compilers/llvm/7/openmp/default.nix
index a87dd319d8ec..72d0199c47a1 100644
--- a/pkgs/development/compilers/llvm/7/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/7/openmp/default.nix
@@ -33,5 +33,7 @@ stdenv.mkDerivation {
     # "All of the code is dual licensed under the MIT license and the UIUC
     # License (a BSD-like license)":
     license = with lib.licenses; [ mit ncsa ];
+    # Broken on aarch64-darwin.
+    broken = (llvm_meta.broken or false) || (stdenv.isAarch64 && stdenv.isDarwin);
   };
 }
diff --git a/pkgs/development/compilers/llvm/8/openmp/default.nix b/pkgs/development/compilers/llvm/8/openmp/default.nix
index 32b564ff0ecf..be4b73106f9b 100644
--- a/pkgs/development/compilers/llvm/8/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/8/openmp/default.nix
@@ -33,5 +33,7 @@ stdenv.mkDerivation {
     # "All of the code is dual licensed under the MIT license and the UIUC
     # License (a BSD-like license)":
     license = with lib.licenses; [ mit ncsa ];
+    # Broken on aarch64-darwin.
+    broken = (llvm_meta.broken or false) || (stdenv.isAarch64 && stdenv.isDarwin);
   };
 }
diff --git a/pkgs/development/compilers/llvm/9/openmp/default.nix b/pkgs/development/compilers/llvm/9/openmp/default.nix
index 7cd9ad761fdf..1e185d79245e 100644
--- a/pkgs/development/compilers/llvm/9/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/9/openmp/default.nix
@@ -33,5 +33,7 @@ stdenv.mkDerivation rec {
     # "All of the code is dual licensed under the MIT license and the UIUC
     # License (a BSD-like license)":
     license = with lib.licenses; [ mit ncsa ];
+    # Broken on aarch64-darwin.
+    broken = (llvm_meta.broken or false) || (stdenv.isAarch64 && stdenv.isDarwin);
   };
 }
