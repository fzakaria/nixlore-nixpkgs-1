From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.tensorflow: parametrize cudnnAttribute
Date: Wed, 01 Nov 2023 02:00:27 +0000
Message-ID: <264710.patch.3d9d85d082ea@nixpkgs.nixlore.dev>
In-Reply-To: <264710@nixpkgs.nixlore.dev>
References: <264710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264710/commits/3d9d85d082ea51669ca46a2c2f8cd1d6aa373dc4
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 8714a77d8812..079a3ff03a46 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -20,6 +20,10 @@
 , config
 , cudaSupport ? config.cudaSupport
 , cudaPackagesGoogle
+# use compatible cuDNN (https://www.tensorflow.org/install/source#gpu)
+# cudaPackages.cudnn led to this:
+# https://github.com/tensorflow/tensorflow/issues/60398
+, cudnnAttribute ? "cudnn_8_6"
 , cudaCapabilities ? cudaPackagesGoogle.cudaFlags.cudaCapabilities
 , mklSupport ? false, mkl
 , tensorboardSupport ? true
@@ -54,10 +58,6 @@ let
     else if originalStdenv.isDarwin then llvmPackages_11.stdenv
     else originalStdenv;
   inherit (cudaPackagesGoogle) cudatoolkit nccl;
-  # use compatible cuDNN (https://www.tensorflow.org/install/source#gpu)
-  # cudaPackages.cudnn led to this:
-  # https://github.com/tensorflow/tensorflow/issues/60398
-  cudnnAttribute = "cudnn_8_6";
   cudnn = cudaPackagesGoogle.${cudnnAttribute};
   gentoo-patches = fetchzip {
     url = "https://dev.gentoo.org/~perfinion/patches/tensorflow-patches-2.12.0.tar.bz2";
