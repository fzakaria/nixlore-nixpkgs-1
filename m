From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bash: Make it possible to set alternative LS_COLORS
Date: Wed, 12 Mar 2025 19:01:51 +0000
Message-ID: <389316.patch.5ea69c877209@nixpkgs.nixlore.dev>
In-Reply-To: <389316@nixpkgs.nixlore.dev>
References: <389316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389316/commits/5ea69c877209c97d9042d9f1f79a5e0c52448eee
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/bash/ls-colors.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/bash/ls-colors.nix b/nixos/modules/programs/bash/ls-colors.nix
index ea0ac0d392af..bb78303fe7b6 100644
--- a/nixos/modules/programs/bash/ls-colors.nix
+++ b/nixos/modules/programs/bash/ls-colors.nix
@@ -13,11 +13,17 @@ in
     programs.bash.enableLsColors = lib.mkEnableOption "extra colors in directory listings" // {
       default = true;
     };
+    programs.bash.lsColorsFile = lib.mkOption {
+      type = lib.types.path;
+      default = "";
+      example = lib.literalExpression "\${pkgs.dircolors-solarized}/ansi-dark";
+      description = "Alternative colorscheme for ls colors";
+    };
   };
 
   config = lib.mkIf enable {
     programs.bash.promptPluginInit = ''
-      eval "$(${pkgs.coreutils}/bin/dircolors -b)"
+      eval "$(${pkgs.coreutils}/bin/dircolors -b ${config.programs.bash.lsColorsFile})"
     '';
   };
 }
