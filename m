From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] nixos/steam: provide example in extraCompatPackages
Date: Sun, 17 Mar 2024 06:55:57 +0000
Message-ID: <296575.patch.bdc55d2f8671@nixpkgs.nixlore.dev>
In-Reply-To: <296575@nixpkgs.nixlore.dev>
References: <296575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296575/commits/bdc55d2f8671881b81d6797928b3e7569235b1ba
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 8fc0f35c0dce..c93a34f61849 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -74,6 +74,11 @@ in {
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
