From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/71] python3Packages.torchaudio: CUDA fixups
Date: Tue, 23 Apr 2024 03:54:56 +0000
Message-ID: <306172.patch.255347ef05ca@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/255347ef05caa74d229e6384081032448e9dcd01
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchaudio/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index f736036b1350..3a8abdb3e93b 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -12,7 +12,6 @@
   torch,
 
   cudaSupport ? torch.cudaSupport,
-  cudaPackages,
   rocmSupport ? torch.rocmSupport,
   rocmPackages,
 
@@ -20,6 +19,7 @@
 }:
 
 let
+  inherit (torch.passthru) cudaPackages;
   # TODO: Reuse one defined in torch?
   # Some of those dependencies are probbly not required,
   # but it breaks when the store path is different between torch and torchaudio
@@ -96,6 +96,8 @@ buildPythonPackage rec {
         --replace "/.info/version-dev" "/.info/version"
     '';
 
+  # NOTE: Ignore the CMake output about building with cuDNN or cuSPARSELt; that's due to re-use of PyTorch's CMake
+  # files. PyTorch Audio doesn't use cuDNN or cuSPARSELt: https://github.com/pytorch/audio/issues/3472.
   env = {
     TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" torch.cudaCapabilities}";
   };
