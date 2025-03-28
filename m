From: "Vladimir Rubin" <vavakado@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blender: move openUsdSupport from let-in to attrs
Date: Fri, 28 Mar 2025 15:50:40 +0000
Message-ID: <394035.patch.203fdbd94a7c@nixpkgs.nixlore.dev>
In-Reply-To: <394035@nixpkgs.nixlore.dev>
References: <394035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394035/commits/203fdbd94a7c06ffaea10ed387d5e036b0c6ac95
X-GitHub-Login: vavakado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the reason for this change is having openUsdSupport in the let-in block
doesn't let users change it with overrides, but some users might want to
disable openusd support as it increases the build time by a lot
---
 pkgs/by-name/bl/blender/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 6d4516c07a6e..87dbe51ba6b5 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -53,6 +53,7 @@
   llvmPackages,
   makeWrapper,
   mesa,
+  openUsdSupport ? !stdenv.hostPlatform.isDarwin,
   openal,
   opencollada-blender,
   opencolorio,
@@ -92,7 +93,6 @@ let
     (!stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) || stdenv.hostPlatform.isDarwin;
   openImageDenoiseSupport =
     (!stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) || stdenv.hostPlatform.isDarwin;
-  openUsdSupport = !stdenv.hostPlatform.isDarwin;
   vulkanSupport = !stdenv.hostPlatform.isDarwin;
 
   python3 = python3Packages.python;
