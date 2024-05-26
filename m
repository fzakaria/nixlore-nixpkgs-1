From: "Coca" <coca16622@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spectacle: fix cuda support
Date: Sun, 26 May 2024 17:41:56 +0000
Message-ID: <314902.patch.aa9b0ef26a0b@nixpkgs.nixlore.dev>
In-Reply-To: <314902@nixpkgs.nixlore.dev>
References: <314902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314902/commits/aa9b0ef26a0be224847b6f4fe3d9d1c52ee44147
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/spectacle/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/spectacle/default.nix b/pkgs/kde/gear/spectacle/default.nix
index 576c2de08a5e..283e0cd175fb 100644
--- a/pkgs/kde/gear/spectacle/default.nix
+++ b/pkgs/kde/gear/spectacle/default.nix
@@ -1,12 +1,24 @@
 {
+  lib,
+  config,
   mkKdeDerivation,
   qtwayland,
   qtmultimedia,
   opencv,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages,
 }:
 mkKdeDerivation {
   pname = "spectacle";
 
-  extraBuildInputs = [qtwayland qtmultimedia opencv];
+  extraBuildInputs = [
+    qtwayland
+    qtmultimedia
+    opencv
+  ] ++ lib.optionals cudaSupport [
+    cudaPackages.cuda_cudart
+    cudaPackages.cuda_nvcc
+  ];
+
   meta.mainProgram = "spectacle";
 }
