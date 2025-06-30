From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.flashinfer: Respect NIX_BUILD_CORES
Date: Mon, 30 Jun 2025 01:42:48 +0000
Message-ID: <421155.patch.aebd0b42c765@nixpkgs.nixlore.dev>
In-Reply-To: <421155@nixpkgs.nixlore.dev>
References: <421155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421155/commits/aebd0b42c765bd0ba7a63919670fe3dd61444ac4
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flashinfer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/flashinfer/default.nix b/pkgs/development/python-modules/flashinfer/default.nix
index 83b91b746e7c..efd7d39bcbcb 100644
--- a/pkgs/development/python-modules/flashinfer/default.nix
+++ b/pkgs/development/python-modules/flashinfer/default.nix
@@ -77,6 +77,7 @@ buildPythonPackage {
   preConfigure = ''
     export FLASHINFER_ENABLE_AOT=1
     export TORCH_NVCC_FLAGS="--maxrregcount=64"
+    export MAX_JOBS="$NIX_BUILD_CORES"
   '';
 
   TORCH_CUDA_ARCH_LIST = lib.concatStringsSep ";" torch.cudaCapabilities;
