From: =?utf-8?q?=E5=8C=97=E9=9B=81_Cryolitia?= <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Mon, 27 May 2024 17:40:52 +0000
Message-ID: <315149.patch.1652a914fd32@nixpkgs.nixlore.dev>
In-Reply-To: <315149@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149/commits/1652a914fd32680fd8e6947a738b87c0fd41fa2b
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 6af8d3aea903..5138588dbd3e 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -104,8 +104,9 @@ in {
 
     fontPackages = lib.mkOption {
       type = lib.types.listOf lib.types.package;
-      default = config.fonts.packages;
-      defaultText = lib.literalExpression "fonts.packages";
+      # `fonts.packages` is a list of paths now, filter out which are not packages
+      default = builtins.filter lib.types.package.check config.fonts.packages;
+      defaultText = lib.literalExpression "builtins.filter lib.types.package.check config.fonts.packages";
       example = lib.literalExpression "with pkgs; [ source-han-sans ]";
       description = ''
         Font packages to use in Steam.
