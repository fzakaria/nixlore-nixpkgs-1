From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] [mass-rebuild] mesa: convert vulkanLayers option to use lib.meson*
Date: Wed, 27 Mar 2024 20:14:16 +0000
Message-ID: <299572.patch.2fae64b3359e@nixpkgs.nixlore.dev>
In-Reply-To: <299572@nixpkgs.nixlore.dev>
References: <299572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299572/commits/2fae64b3359e489d5168093b07ce930f9c9d2b44
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 782aede4e09d..720b1805f11d 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -276,7 +276,7 @@ self = stdenv.mkDerivation {
   ++ lib.optionals enablePatentEncumberedCodecs [
     (lib.mesonOption "video-codecs" "all")
   ] ++ lib.optionals (vulkanLayers != []) [
-    "-D vulkan-layers=${builtins.concatStringsSep "," vulkanLayers}"
+    (lib.mesonOption "vulkan-layers" (builtins.concatStringsSep "," vulkanLayers))
   ];
 
   strictDeps = true;
