From: "Maximilian Marx" <mmarx@wh2.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] electron: add pipewire to RPATH
Date: Fri, 12 Apr 2024 11:10:16 +0000
Message-ID: <303590.patch.044343966568@nixpkgs.nixlore.dev>
In-Reply-To: <303590@nixpkgs.nixlore.dev>
References: <303590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303590/commits/044343966568b5a7ba61a84c61098521bb2c835a
X-GitHub-Login: mmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/common.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index 6084fc3c8ebd..edecc91a37cb 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -13,7 +13,7 @@
 , unzip
 , pkgs
 , pkgsBuildHost
-
+, pipewire
 , info
 }:
 
@@ -194,6 +194,7 @@ in (chromium.override { upstream-info = info.chromium; }).mkDerivation (base: {
     let
       libPath = lib.makeLibraryPath [
         libnotify
+        pipewire
       ];
     in
   base.postFixup + ''
