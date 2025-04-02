From: "gbtb" <37017396+gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nvtopPackages: applied formatting
Date: Wed, 02 Apr 2025 09:29:45 +0000
Message-ID: <395432.patch.ff38a754a4bd@nixpkgs.nixlore.dev>
In-Reply-To: <395432@nixpkgs.nixlore.dev>
References: <395432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395432/commits/ff38a754a4bd6350b49109b0ba77e02eb713c0de
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/nvtop/build-nvtop.nix | 2 +-
 pkgs/tools/system/nvtop/default.nix     | 5 ++++-
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
index 8a7aa093df94..c379493e8aee 100644
--- a/pkgs/tools/system/nvtop/build-nvtop.nix
+++ b/pkgs/tools/system/nvtop/build-nvtop.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     (cmakeBool "PANTHOR_SUPPORT" panthor)
     (cmakeBool "ASCEND_SUPPORT" ascend)
     (cmakeBool "V3D_SUPPORT" v3d)
-    (cmakeBool "TPU_SUPPORT" tpu) #requires libtpuinfo which is not packaged yet
+    (cmakeBool "TPU_SUPPORT" tpu) # requires libtpuinfo which is not packaged yet
   ];
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
index a8d9a3ed3029..d9eb3f973dca 100644
--- a/pkgs/tools/system/nvtop/default.nix
+++ b/pkgs/tools/system/nvtop/default.nix
@@ -14,7 +14,10 @@ let
   ];
   # these GPU families are partially supported upstream, they are also tricky to build in nixpkgs
   # volunteers with specific hardware needed to build and test these package variants
-  additionalGPUFamilies = [ "ascend" "tpu" ];
+  additionalGPUFamilies = [
+    "ascend"
+    "tpu"
+  ];
   defaultSupport = builtins.listToAttrs (
     # apple can only build on darwin, and it can't build everything else, and vice versa
     builtins.map (gpu: {
