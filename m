From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opencv: fix fallback which causes infinite recursion
Date: Fri, 28 Feb 2025 15:44:26 +0000
Message-ID: <385821.patch.32ad75bfe7f2@nixpkgs.nixlore.dev>
In-Reply-To: <385821@nixpkgs.nixlore.dev>
References: <385821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385821/commits/32ad75bfe7f293c30b9d182d5852a5ba1690e3ba
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 8e167b98cec3..dd9a3fd73bb2 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -43,7 +43,7 @@
 , enableCublas ? enableCuda
 , enableCudnn ? false # NOTE: CUDNN has a large impact on closure size so we disable it by default
 , enableCufft ? enableCuda
-, cudaPackages ? cudaPackages
+, cudaPackages
 , nvidia-optical-flow-sdk
 
 , enableLto ? true
