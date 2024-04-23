From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/71] maa-assistant-arknights: CUDA fixups
Date: Tue, 23 Apr 2024 03:54:42 +0000
Message-ID: <306172.patch.ba603ab952ce@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/ba603ab952ce8200eec2250d26027da4e0ed5897
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix | 2 +-
 pkgs/by-name/ma/maa-assistant-arknights/package.nix          | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
index 47a711b1f22e..57c7ab18b89a 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/fastdeploy-ppocr.nix
@@ -8,10 +8,10 @@
   onnxruntime,
   opencv,
   cudaSupport ? config.cudaSupport,
-  cudaPackages ? { },
 }@inputs:
 
 let
+  inherit (opencv.passthru) cudaPackages;
   effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
   inherit (cudaPackages.flags) cmakeCudaArchitecturesString;
 in
diff --git a/pkgs/by-name/ma/maa-assistant-arknights/package.nix b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
index 27ef0e428cc5..d291ee3aab5e 100644
--- a/pkgs/by-name/ma/maa-assistant-arknights/package.nix
+++ b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
@@ -12,10 +12,10 @@
   opencv,
   isBeta ? false,
   cudaSupport ? config.cudaSupport,
-  cudaPackages ? { },
 }:
 
 let
+  inherit (opencv.passthru) cudaPackages;
   fastdeploy = callPackage ./fastdeploy-ppocr.nix { };
   sources = lib.importJSON ./pin.json;
 in
