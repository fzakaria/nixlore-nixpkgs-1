From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cudaPackages.autoAddCudaCompatRunpathHook: dummy libcudaPath when broken
Date: Tue, 12 Dec 2023 16:16:19 +0000
Message-ID: <273781.patch.445ab0553f2c@nixpkgs.nixlore.dev>
In-Reply-To: <273781@nixpkgs.nixlore.dev>
References: <273781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273781/commits/445ab0553f2c6a3e68508c2d62566bb234db4524
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
