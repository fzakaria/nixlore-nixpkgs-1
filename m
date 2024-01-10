From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/34] cudaPackages.saxpy: getDev/getLib would not always select the desired output
Date: Wed, 10 Jan 2024 02:37:13 +0000
Message-ID: <279952.patch.3fc9e9baf478@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/3fc9e9baf4786acc679ff11e4cd0f2377b6c2e96
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/saxpy/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/saxpy/default.nix b/pkgs/development/cuda-modules/saxpy/default.nix
index e8701f0fd2df..158b4cf846cc 100644
--- a/pkgs/development/cuda-modules/saxpy/default.nix
+++ b/pkgs/development/cuda-modules/saxpy/default.nix
@@ -16,7 +16,6 @@ let
     flags
     libcublas
     ;
-  inherit (lib) getDev getLib getOutput;
 in
 backendStdenv.mkDerivation {
   pname = "saxpy";
@@ -37,10 +36,9 @@ backendStdenv.mkDerivation {
   buildInputs =
     lib.optionals (cudaOlder "11.4") [cudatoolkit]
     ++ lib.optionals (cudaAtLeast "11.4") [
-      (getDev libcublas)
-      (getLib libcublas)
-      (getOutput "static" libcublas)
       cuda_cudart
+      libcublas.dev
+      libcublas.lib
     ]
     ++ lib.optionals (cudaAtLeast "12.0") [cuda_cccl];
 
