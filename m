From: "SomeoneSerge" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] cudaPackages*: pin cudnn so as to support tensorrt when possible
Date: Tue, 13 May 2025 12:01:47 +0000
Message-ID: <406740.patch.5038b7f0f50a@nixpkgs.nixlore.dev>
In-Reply-To: <406740@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740/commits/5038b7f0f50ad10b7021e6206a9ac085d0780ca2
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix  | 65 +++++++++++++++++++++++++-------
 pkgs/top-level/cuda-packages.nix |  5 ++-
 2 files changed, 56 insertions(+), 14 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a069244dbc7..223227660ed9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2722,21 +2722,60 @@ with pkgs;
   # Top-level fix-point used in `cudaPackages`' internals
   _cuda = import ../development/cuda-modules/_cuda;
 
-  cudaPackages_11_4 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.4"; };
-  cudaPackages_11_5 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.5"; };
-  cudaPackages_11_6 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.6"; };
-  cudaPackages_11_7 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.7"; };
-  cudaPackages_11_8 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "11.8"; };
+  cudaPackages_11_4 = callPackage ./cuda-packages.nix {
+    pinProducts.cuda = "11.4";
+    pinProducts.cudnn = "8.2";
+  };
+  cudaPackages_11_5 = callPackage ./cuda-packages.nix {
+    pinProducts.cuda = "11.5";
+    pinProducts.cudnn = "8.4";
+  };
+  cudaPackages_11_6 = callPackage ./cuda-packages.nix {
+    pinProducts.cuda = "11.6";
+    pinProducts.cudnn = "8.4";
+  };
+  cudaPackages_11_7 = callPackage ./cuda-packages.nix {
+    pinProducts.cuda = "11.7";
+    pinProducts.cudnn = "8.4";
+  };
+  cudaPackages_11_8 = callPackage ./cuda-packages.nix {
+    pinProducts.cuda = "11.8";
+    pinProducts.cudnn = if stdenv.hostPlatform.isAarch64 then "8.6" else "8.9";
+  };
   cudaPackages_11 = recurseIntoAttrs cudaPackages_11_8;
 
-  cudaPackages_12_0 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "12.0"; };
-  cudaPackages_12_1 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "12.1"; };
-  cudaPackages_12_2 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "12.2"; };
-  cudaPackages_12_3 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "12.3"; };
-  cudaPackages_12_4 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "12.4"; };
-  cudaPackages_12_5 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "12.5"; };
-  cudaPackages_12_6 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "12.6"; };
-  cudaPackages_12_8 = callPackage ./cuda-packages.nix { cudaMajorMinorVersion = "12.8"; };
+  cudaPackages_12_0 = callPackage ./cuda-packages.nix {
+    pinProducts.cuda = "12.0";
+    pinProducts.cudnn = "8.9";
+  };
+  cudaPackages_12_1 = callPackage ./cuda-packages.nix {
+    pinProducts.cuda = "12.1";
+    pinProducts.cudnn = "8.9";
+  };
+  cudaPackages_12_2 = callPackage ./cuda-packages.nix {
+    pinProducts.cuda = "12.2";
+    pinProducts.cudnn = "9.7";
+  };
+  cudaPackages_12_3 = callPackage ./cuda-packages.nix {
+    pinProducts.cuda = "12.3";
+    pinProducts.cudnn = "9.7";
+  };
+  cudaPackages_12_4 = callPackage ./cuda-packages.nix {
+    pinProducts.cuda = "12.4";
+    pinProducts.cudnn = "9.7";
+  };
+  cudaPackages_12_5 = callPackage ./cuda-packages.nix {
+    pinProducts.cuda = "12.5";
+    pinProducts.cudnn = "9.7";
+  };
+  cudaPackages_12_6 = callPackage ./cuda-packages.nix {
+    pinProducts.cuda = "12.6";
+    pinProducts.cudnn = "9.7";
+  };
+  cudaPackages_12_8 = callPackage ./cuda-packages.nix {
+    pinProducts.cuda = "12.8";
+    pinProducts.cudnn = "9.7";
+  };
   cudaPackages_12 = cudaPackages_12_8; # Latest supported by cudnn
 
   cudaPackages = recurseIntoAttrs cudaPackages_12;
diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index 4d0b54645667..40bbdb8a150f 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -23,7 +23,10 @@
 {
   config,
   _cuda,
-  cudaMajorMinorVersion, # Left for compatibility
+  # Left for compatibility
+  cudaMajorMinorVersion ?
+    pinProducts.cuda
+      or (throw "cuda-packages.nix expects `pinProducts`, `cudaBlueprint`, or `cudaMajorMinorVersion` as argument"),
   pinProducts ? {
     cuda = cudaMajorMinorVersion;
   },
