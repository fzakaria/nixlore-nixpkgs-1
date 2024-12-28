From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blender: use stdenv from cudaPackages when building with CUDA
Date: Sat, 28 Dec 2024 19:13:23 +0000
Message-ID: <368896.patch.c3cfbd523eba@nixpkgs.nixlore.dev>
In-Reply-To: <368896@nixpkgs.nixlore.dev>
References: <368896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368896/commits/c3cfbd523eba63a6d9aa5b5b0f9652b938b1fc33
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise stdenv may have an incompatible compiler, as is currently the
case, so this fixes the build with cudaSupport.
---
 pkgs/applications/misc/blender/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index f486a8e6dcff..2df2e3a08805 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -88,6 +88,8 @@
 }:
 
 let
+  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
+
   embreeSupport =
     (!stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) || stdenv.hostPlatform.isDarwin;
   openImageDenoiseSupport =
@@ -110,7 +112,7 @@ let
   };
 in
 
-stdenv.mkDerivation (finalAttrs: {
+stdenv'.mkDerivation (finalAttrs: {
   pname = "blender";
   version = "4.3.2";
 
