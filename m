From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python312Packages.vllm: unbreak in vanilla nixpkgs (default to rocm)
Date: Thu, 18 Jul 2024 20:14:42 +0000
Message-ID: <328258.patch.17a50f14daaf@nixpkgs.nixlore.dev>
In-Reply-To: <328258@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258/commits/17a50f14daaf1ef506f1ef61c7f5bcbbb922c629
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: cfhammill <christopher.hammill@unityhealth.to>
---
 pkgs/development/python-modules/vllm/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index 78e683c534b5..3b9e6ee43487 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -41,7 +41,8 @@
   cudaSupport ? config.cudaSupport,
   cudaPackages ? { },
 
-  rocmSupport ? config.rocmSupport,
+  # Has to be either rocm or cuda, default to the free one
+  rocmSupport ? !config.cudaSupport,
   rocmPackages ? { },
   gpuTargets ? [ ],
 }@args:
