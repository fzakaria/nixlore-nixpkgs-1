From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/steam: provide example in extraCompatPackages
Date: Sun, 17 Mar 2024 18:42:37 +0000
Message-ID: <296724.patch.4c3e56ecb30e@nixpkgs.nixlore.dev>
In-Reply-To: <296724@nixpkgs.nixlore.dev>
References: <296724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296724/commits/4c3e56ecb30e11a5007d6c021f583a6905fc617e
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bdc55d2f8671881b81d6797928b3e7569235b1ba)
---
 nixos/modules/programs/steam.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 149941775317..8a0148658af3 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -72,6 +72,11 @@ in {
     extraCompatPackages = mkOption {
       type = types.listOf types.package;
       default = [ ];
+      example = literalExpression ''
+        with pkgs; [
+          proton-ge-bin
+        ]
+      '';
       description = lib.mdDoc ''
         Extra packages to be used as compatibility tools for Steam on Linux. Packages will be included
         in the `STEAM_EXTRA_COMPAT_TOOLS_PATHS` environmental variable. For more information see
