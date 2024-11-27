From: "Makuru" <Makuru@Makuru.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/image: added the option to compress to qcow2
Date: Wed, 27 Nov 2024 14:15:03 +0000
Message-ID: <359588.patch.d9ad7e2c75fd@nixpkgs.nixlore.dev>
In-Reply-To: <359588@nixpkgs.nixlore.dev>
References: <359588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359588/commits/d9ad7e2c75fd8057d23ebe8a91cf0f035c879305
X-GitHub-Login: makuru-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/image/repart-image.nix | 3 +++
 nixos/modules/image/repart.nix       | 3 ++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
index bbcf4815aced..65cf13514d78 100644
--- a/nixos/modules/image/repart-image.nix
+++ b/nixos/modules/image/repart-image.nix
@@ -23,6 +23,7 @@
   # compression tools
 , zstd
 , xz
+, qemu-utils
 
   # arguments
 , name
@@ -87,11 +88,13 @@ let
   compressionPkg = {
     "zstd" = zstd;
     "xz" = xz;
+    "qcow2-compressed" = qemu-utils;
   }."${compression.algorithm}";
 
   compressionCommand = {
     "zstd" = "zstd --no-progress --threads=$NIX_BUILD_CORES -${toString compression.level}";
     "xz" = "xz --keep --verbose --threads=$NIX_BUILD_CORES -${toString compression.level}";
+    "qcow2-compressed" = "mv -v $f ${imageFileBasename}.qcow2 && qemu-img convert -O qcow2 -c -m $NIX_BUILD_CORES ${imageFileBasename}.qcow2";
   }."${compression.algorithm}";
 in
   stdenvNoCC.mkDerivation (finalAttrs:
diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index 544779cd6e9b..d068a9de9248 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -113,7 +113,7 @@ in
       enable = lib.mkEnableOption "Image compression";
 
       algorithm = lib.mkOption {
-        type = lib.types.enum [ "zstd" "xz" ];
+        type = lib.types.enum [ "zstd" "xz" "qcow2-compressed" ];
         default = "zstd";
         description = "Compression algorithm";
       };
@@ -274,6 +274,7 @@ in
           {
             "zstd" = ".zst";
             "xz" = ".xz";
+            "qcow2-compressed" = ".qcow2";
           }."${cfg.compression.algorithm}";
 
         makeClosure = paths: pkgs.closureInfo { rootPaths = paths; };
