From: "Robert Rose" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/repart: add zstd-seekable compression algorithm
Date: Thu, 06 Mar 2025 16:29:16 +0000
Message-ID: <387636.patch.119b75c310b4@nixpkgs.nixlore.dev>
In-Reply-To: <387636@nixpkgs.nixlore.dev>
References: <387636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387636/commits/119b75c310b4ed58a72ebdbd37e90a10d4d2f0c6
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The seekable format splits compressed data into a series of independent
frames, each of which can be decompressed individually. This allows to
distribute images in smaller chunks and allows image downloads to be
paused and resumed later from the same point.

Seekable archives as a whole can be decompressed with any regular zstd
decompressor. However, partial decompression requires to know the
starting position of the desired frame, which can be extracted from a
skippable frame (aka seektable) that is appended to the compressed data.
---
 nixos/modules/image/repart-image.nix |  3 +++
 nixos/modules/image/repart.nix       |  4 +++-
 pkgs/by-name/ze/zeekstd/package.nix  | 14 +++++---------
 3 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
index e8924ec8519d..09cc23dbd7e3 100644
--- a/nixos/modules/image/repart-image.nix
+++ b/nixos/modules/image/repart-image.nix
@@ -24,6 +24,7 @@
   # compression tools
 , zstd
 , xz
+, zeekstd
 
   # arguments
 , name
@@ -89,11 +90,13 @@ let
   compressionPkg = {
     "zstd" = zstd;
     "xz" = xz;
+    "zstd-seekable" = zeekstd;
   }."${compression.algorithm}";
 
   compressionCommand = {
     "zstd" = "zstd --no-progress --threads=$NIX_BUILD_CORES -${toString compression.level}";
     "xz" = "xz --keep --verbose --threads=$NIX_BUILD_CORES -${toString compression.level}";
+    "zstd-seekable" = "zeekstd --quiet --max-frame-size 2M --compression-level ${toString compression.level}";
   }."${compression.algorithm}";
 in
   stdenvNoCC.mkDerivation (finalAttrs:
diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index 544779cd6e9b..c8540824c16b 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -113,7 +113,7 @@ in
       enable = lib.mkEnableOption "Image compression";
 
       algorithm = lib.mkOption {
-        type = lib.types.enum [ "zstd" "xz" ];
+        type = lib.types.enum [ "zstd" "xz" "zstd-seekable" ];
         default = "zstd";
         description = "Compression algorithm";
       };
@@ -274,6 +274,7 @@ in
           {
             "zstd" = ".zst";
             "xz" = ".xz";
+            "zstd-seekable" = ".zst";
           }."${cfg.compression.algorithm}";
 
         makeClosure = paths: pkgs.closureInfo { rootPaths = paths; };
@@ -298,6 +299,7 @@ in
           level = lib.mkOptionDefault {
             "zstd" = 3;
             "xz" = 3;
+            "zstd-seekable" = 3;
           }."${cfg.compression.algorithm}";
         };
 
diff --git a/pkgs/by-name/ze/zeekstd/package.nix b/pkgs/by-name/ze/zeekstd/package.nix
index c9da3c9542bc..40b283922f5d 100644
--- a/pkgs/by-name/ze/zeekstd/package.nix
+++ b/pkgs/by-name/ze/zeekstd/package.nix
@@ -3,30 +3,26 @@
   lib,
   rustPlatform,
 }:
-let
-  version = "0.2.2";
-in
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zeekstd";
-  inherit version;
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "rorosen";
     repo = "zeekstd";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Blyp5GpnytB3S4k6lp2fAwXueaUtXqPW+WLEmFNPZc0=";
   };
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-bbl0zHxd2HYkctX029mtxDciC2tnPVTlHxYyetmtuw0=";
-  stripAllList = [ "bin" ];
 
   meta = {
     description = "CLI tool that works with the zstd seekable format";
     homepage = "https://github.com/rorosen/zeekstd";
-    changelog = "https://github.com/rorosen/zeekstd/releases/tag/v${version}";
+    changelog = "https://github.com/rorosen/zeekstd/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.rorosen ];
     mainProgram = "zeekstd";
   };
-}
+})
