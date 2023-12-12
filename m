From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cudaPackages.autoAddCudaCompatRunpathHook: broken on non-jetsons
Date: Tue, 12 Dec 2023 16:16:18 +0000
Message-ID: <273781.patch.d00d3d52f6cd@nixpkgs.nixlore.dev>
In-Reply-To: <273781@nixpkgs.nixlore.dev>
References: <273781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273781/commits/d00d3d52f6cd34a92ed9580ac1f3921140267444
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...to prevent the evaluation of cuda_compat
---
 pkgs/development/cuda-modules/setup-hooks/extension.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
index 964c383a735d..3ca69a38233a 100644
--- a/pkgs/development/cuda-modules/setup-hooks/extension.nix
+++ b/pkgs/development/cuda-modules/setup-hooks/extension.nix
@@ -60,6 +60,7 @@ final: _: {
             substitutions = {
               libcudaPath = "${cuda_compat}/compat";
             };
+            meta.broken = !final.flags.isJetsonBuild;
           }
           ./auto-add-cuda-compat-runpath.sh
       )
