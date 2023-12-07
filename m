From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] cudaPackages.autoAddCudaCompatRunpathHook: dummy libcudaPath when broken
Date: Thu, 07 Dec 2023 22:51:29 +0000
Message-ID: <272784.patch.616a21d01dd4@nixpkgs.nixlore.dev>
In-Reply-To: <272784@nixpkgs.nixlore.dev>
References: <272784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272784/commits/616a21d01dd49ecf1caec9669bf1f596eaf12845
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 076fc3ad3158bdf0b04374570dfaa30fd0aaf9a9)
---
 pkgs/development/cuda-modules/setup-hooks/extension.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/setup-hooks/extension.nix b/pkgs/development/cuda-modules/setup-hooks/extension.nix
index 3ca69a38233a..930730ce6c06 100644
--- a/pkgs/development/cuda-modules/setup-hooks/extension.nix
+++ b/pkgs/development/cuda-modules/setup-hooks/extension.nix
@@ -58,7 +58,8 @@ final: _: {
           {
             name = "auto-add-cuda-compat-runpath-hook";
             substitutions = {
-              libcudaPath = "${cuda_compat}/compat";
+              # Hotfix Ofborg evaluation
+              libcudaPath = if final.flags.isJetsonBuild then "${cuda_compat}/compat" else null;
             };
             meta.broken = !final.flags.isJetsonBuild;
           }
