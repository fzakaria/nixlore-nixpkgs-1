From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koboldcpp: fix CUDA_DOCKER_ARCH make flag
Date: Tue, 23 Jul 2024 15:01:40 +0000
Message-ID: <329426.patch.db9fe54a3354@nixpkgs.nixlore.dev>
In-Reply-To: <329426@nixpkgs.nixlore.dev>
References: <329426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329426/commits/db9fe54a3354396bf4c0b4e5a79a9261be4c2f84
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Previously, the value was "assembled" using additional logic, but
  when switching to a different method, an oversight was made, and
  `sm_` was forgotten to be removed
---
 pkgs/by-name/ko/koboldcpp/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
index 8f23b6167e3d..a8266c55e85f 100644
--- a/pkgs/by-name/ko/koboldcpp/package.nix
+++ b/pkgs/by-name/ko/koboldcpp/package.nix
@@ -129,8 +129,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     (makeBool "LLAMA_CLBLAST" clblastSupport)
     (makeBool "LLAMA_VULKAN" vulkanSupport)
     (makeBool "LLAMA_METAL" metalSupport)
-    (lib.optionals cublasSupport "CUDA_DOCKER_ARCH=sm_${builtins.head cudaArches}")
-  ];
+  ] ++ lib.optionals cublasSupport [ "CUDA_DOCKER_ARCH=${builtins.head cudaArches}" ];
 
   installPhase = ''
     runHook preInstall
