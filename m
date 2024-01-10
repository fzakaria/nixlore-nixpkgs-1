From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/34] cuda-modules/saxpy: remove CMAKE_VERBOSE_MAKEFILE
Date: Wed, 10 Jan 2024 02:37:03 +0000
Message-ID: <279952.patch.2b6a5a9107ba@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/2b6a5a9107ba628715734cb2dda5a889090a986d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/saxpy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/saxpy/default.nix b/pkgs/development/cuda-modules/saxpy/default.nix
index be31ced11be7..e8701f0fd2df 100644
--- a/pkgs/development/cuda-modules/saxpy/default.nix
+++ b/pkgs/development/cuda-modules/saxpy/default.nix
@@ -45,7 +45,6 @@ backendStdenv.mkDerivation {
     ++ lib.optionals (cudaAtLeast "12.0") [cuda_cccl];
 
   cmakeFlags = [
-    (lib.cmakeBool "CMAKE_VERBOSE_MAKEFILE" true)
     (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" (
       with flags; lib.concatStringsSep ";" (lib.lists.map dropDot cudaCapabilities)
     ))
