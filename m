From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-ext4-fs: enable parallel compression for zstd
Date: Thu, 12 Dec 2024 17:39:44 +0000
Message-ID: <364666.patch.2ec06a51a084@nixpkgs.nixlore.dev>
In-Reply-To: <364666@nixpkgs.nixlore.dev>
References: <364666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364666/commits/2ec06a51a084b24c52d73e1c9aedaf6cca8f87d1
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... as done in a couple of other image builders already
---
 nixos/lib/make-ext4-fs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/make-ext4-fs.nix b/nixos/lib/make-ext4-fs.nix
index 5aa90aacf72e..113ca0c1420f 100644
--- a/nixos/lib/make-ext4-fs.nix
+++ b/nixos/lib/make-ext4-fs.nix
@@ -102,7 +102,7 @@ pkgs.stdenv.mkDerivation {
 
     if [ ${builtins.toString compressImage} ]; then
       echo "Compressing image"
-      zstd -v --no-progress ./$img -o $out
+      zstd -T$NIX_BUILD_CORES -v --no-progress ./$img -o $out
     fi
   '';
 }
