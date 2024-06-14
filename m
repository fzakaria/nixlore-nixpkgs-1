From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] python3Packages.torch: move rocmPackages version selection to caller
Date: Fri, 14 Jun 2024 03:48:17 +0000
Message-ID: <319711.patch.3cd9209e6eec@nixpkgs.nixlore.dev>
In-Reply-To: <319711@nixpkgs.nixlore.dev>
References: <319711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319711/commits/3cd9209e6eecc0a6c4cc5106f56c5cfa99e77b37
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/default.nix | 4 +---
 pkgs/top-level/python-packages.nix                | 1 +
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
index a70532556416..08697098db10 100644
--- a/pkgs/development/python-modules/torch/default.nix
+++ b/pkgs/development/python-modules/torch/default.nix
@@ -81,7 +81,7 @@
 
   # ROCm dependencies
   rocmSupport ? config.rocmSupport,
-  rocmPackages_5,
+  rocmPackages,
   gpuTargets ? [ ],
 }:
 
@@ -176,8 +176,6 @@ let
       ++ optionals (cudaAtLeast "11.8") [ cuda_profiler_api ]
     );
 
-  rocmPackages = rocmPackages_5;
-
   setBool = v: if v then "1" else "0";
 
   # https://github.com/pytorch/pytorch/blob/v2.3.1/torch/utils/cpp_extension.py#L1955-L1956
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b2a068920f9..31691ee6e5b5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15401,6 +15401,7 @@ self: super: with self; {
         cudaPackages.cudnn_8_9 or null
       else
         null;
+    rocmPackages = pkgs.rocmPackages_5;
   };
 
   torch-audiomentations = callPackage ../development/python-modules/torch-audiomentations { };
