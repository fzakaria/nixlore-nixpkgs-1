From: =?utf-8?q?Motiejus_Jak=C5=A1tys?= <motiejus@jakstys.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] compressDrv: get rid of unneeded extra params
Date: Mon, 05 Aug 2024 20:22:13 +0000
Message-ID: <332558.patch.6b70cde2443b@nixpkgs.nixlore.dev>
In-Reply-To: <332558@nixpkgs.nixlore.dev>
References: <332558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332558/commits/6b70cde2443bf2ad64cf071fbb62bba5542aa3a8
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a leftover from the original versions of #292324. Reduces the
API surface to not accept accidental arguments.
---
 pkgs/build-support/compress-drv/default.nix | 2 +-
 pkgs/build-support/compress-drv/web.nix     | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
index f5507cb3d3ed..e583eeb581a0 100644
--- a/pkgs/build-support/compress-drv/default.nix
+++ b/pkgs/build-support/compress-drv/default.nix
@@ -36,7 +36,7 @@
   examples.
 */
 drv:
-{ formats, compressors, ... }:
+{ formats, compressors }:
 let
   validProg =
     ext: prog:
diff --git a/pkgs/build-support/compress-drv/web.nix b/pkgs/build-support/compress-drv/web.nix
index 6ee15e87d13b..548db3245edf 100644
--- a/pkgs/build-support/compress-drv/web.nix
+++ b/pkgs/build-support/compress-drv/web.nix
@@ -95,7 +95,6 @@ drv:
     "gz" = "${zopfli}/bin/zopfli --keep {}";
     "br" = "${brotli}/bin/brotli --keep --no-copy-stat {}";
   },
-  ...
 }:
 compressDrv drv {
   formats = formats ++ extraFormats;
