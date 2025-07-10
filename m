From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sunshine: drop dependency on intel-media-sdk
Date: Thu, 10 Jul 2025 13:59:54 +0000
Message-ID: <424061.patch.4eacb1412e92@nixpkgs.nixlore.dev>
In-Reply-To: <424061@nixpkgs.nixlore.dev>
References: <424061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424061/commits/4eacb1412e92cb1e9b4d61771e10d273afe31108
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was dropped upstream in the 2025.118.151840.
---
 pkgs/by-name/su/sunshine/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 3af68dcfa3d4..cc7c211b49d0 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -39,7 +39,6 @@
   libglvnd,
   numactl,
   amf-headers,
-  intel-media-sdk,
   svt-av1,
   vulkan-loader,
   libappindicator,
@@ -146,9 +145,6 @@ stdenv'.mkDerivation rec {
     ++ lib.optionals cudaSupport [
       cudaPackages.cudatoolkit
       cudaPackages.cuda_cudart
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isx86_64 [
-      intel-media-sdk
     ];
 
   runtimeDependencies = [
