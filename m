From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nv-codec-headers: hide parameter `sources`
Date: Mon, 08 Jul 2024 11:36:00 +0000
Message-ID: <325517.patch.c7316ef96bcb@nixpkgs.nixlore.dev>
In-Reply-To: <325517@nixpkgs.nixlore.dev>
References: <325517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325517/commits/c7316ef96bcb8aa903455611eff3c731076f3672
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to avoid clash with external overlays that use the name `source`.
---
 pkgs/by-name/nv/nv-codec-headers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nv/nv-codec-headers/package.nix b/pkgs/by-name/nv/nv-codec-headers/package.nix
index cb0c222434ce..c1183935b91c 100644
--- a/pkgs/by-name/nv/nv-codec-headers/package.nix
+++ b/pkgs/by-name/nv/nv-codec-headers/package.nix
@@ -3,11 +3,11 @@
   callPackage,
   stdenvNoCC,
   # Configurable options
-  sources ? callPackage ./sources.nix { },
   majorVersion ? "9",
 }:
 
 let
+  sources = callPackage ./sources.nix { };
   pick = {
     "8" = sources.nv-codec-headers-8;
     "9" = sources.nv-codec-headers-9;
@@ -28,7 +28,7 @@ stdenvNoCC.mkDerivation {
   };
 
   meta = {
-    description = "FFmpeg version of headers for NVENC - version ${pick.version}";
+    description = "FFmpeg version of headers for NVENC - major version ${pick.version}";
     homepage = "https://ffmpeg.org/";
     downloadPage = "https://git.videolan.org/?p=ffmpeg/nv-codec-headers.git";
     license = with lib.licenses; [ mit ];
