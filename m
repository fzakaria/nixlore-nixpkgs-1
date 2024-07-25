From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git.compiler-rt: fix darwin patch
Date: Thu, 25 Jul 2024 02:46:38 +0000
Message-ID: <329796.patch.ec1cac64184e@nixpkgs.nixlore.dev>
In-Reply-To: <329796@nixpkgs.nixlore.dev>
References: <329796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329796/commits/ec1cac64184e93a47287c8e0e88c52c1fadbf959
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
index a7de2bb2041c..b84fcab17f1b 100644
--- a/pkgs/development/compilers/llvm/common/default.nix
+++ b/pkgs/development/compilers/llvm/common/default.nix
@@ -595,7 +595,8 @@ let
         ++ lib.optional (lib.versionAtLeast metadata.release_version "19") (
           fetchpatch {
             url = "https://github.com/llvm/llvm-project/pull/99837/commits/14ae0a660a38e1feb151928a14f35ff0f4487351.patch";
-            hash = "sha256-1CkA+RzI+645uG/QXsmOMKrLAjhVpfLUjNtgZ0QTv1E=";
+            hash = "sha256-JykABCaNNhYhZQxCvKiBn54DZ5ZguksgCHnpdwWF2no=";
+            relative = "compiler-rt";
           }
         );
     in
