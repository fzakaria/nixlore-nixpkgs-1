From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/71] dlib: CUDA fixups
Date: Tue, 23 Apr 2024 03:54:37 +0000
Message-ID: <306172.patch.ff6bbe83a43a@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/ff6bbe83a43a20ade2bb40979084725d9e5ebd3e
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dlib/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/dlib/default.nix b/pkgs/development/libraries/dlib/default.nix
index 71325ab93d52..9080c9f3a003 100644
--- a/pkgs/development/libraries/dlib/default.nix
+++ b/pkgs/development/libraries/dlib/default.nix
@@ -28,6 +28,8 @@
     sha256 = "sha256-BpE7ZrtiiaDqwy1G4IHOQBJMr6sAadFbRxsdObs1SIY=";
   };
 
+  strictDeps = true;
+
   postPatch = ''
     rm -rf dlib/external
   '';
@@ -61,13 +63,12 @@
   ]
   ++ lib.optionals guiSupport [ libX11 ]
   ++ lib.optionals cudaSupport (with cudaPackages; [
+    cuda_cccl
     cuda_cudart
-    cuda_nvcc
+    cudnn
     libcublas
     libcurand
     libcusolver
-    cudnn
-    cuda_cccl
   ]);
 
   passthru = {
