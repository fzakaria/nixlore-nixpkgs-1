From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] cudaPackages.autoAddCudaCompatRunpathHook: broken on non-jetsons
Date: Thu, 07 Dec 2023 22:51:28 +0000
Message-ID: <272784.patch.358d3288019c@nixpkgs.nixlore.dev>
In-Reply-To: <272784@nixpkgs.nixlore.dev>
References: <272784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272784/commits/358d3288019cd9d1d5366e7914c4bfd5291deb22
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...to prevent the evaluation of cuda_compat

(cherry picked from commit 6256391a3571679d876ddd58652bdfdc2f5b3ad6)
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
