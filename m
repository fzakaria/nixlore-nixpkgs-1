From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.torch: fix build on x86_64-darwin
Date: Thu, 02 Jan 2025 18:09:07 +0000
Message-ID: <370320.patch.94f245554ee7@nixpkgs.nixlore.dev>
In-Reply-To: <370320@nixpkgs.nixlore.dev>
References: <370320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370320/commits/94f245554ee73bbe76932b168249f857f1a0afe5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index f85ccc9e85f4..26c28096c7ad 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -464,6 +464,10 @@ buildPythonPackage rec {
       NIX_CFLAGS_COMPILE = toString (
         (
           lib.optionals (blas.implementation == "mkl") [ "-Wno-error=array-bounds" ]
+          # error: variable length arrays in C++ are a Clang extension [-Werror,-Wvla-cxx-extension]
+          ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+            "-Wno-error=vla-cxx-extension"
+          ]
           # Suppress gcc regression: avx512 math function raises uninitialized variable warning
           # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=105593
           # See also: Fails to compile with GCC 12.1.0 https://github.com/pytorch/pytorch/issues/77939
