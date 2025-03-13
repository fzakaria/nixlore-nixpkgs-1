From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bash: allow setting lsColorsFile to null
Date: Thu, 13 Mar 2025 16:44:42 +0000
Message-ID: <389549.patch.379eddaed83d@nixpkgs.nixlore.dev>
In-Reply-To: <389549@nixpkgs.nixlore.dev>
References: <389549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389549/commits/379eddaed83d730df6b633d007441c82a87366b2
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 nixos/modules/programs/bash/ls-colors.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/bash/ls-colors.nix b/nixos/modules/programs/bash/ls-colors.nix
index bb78303fe7b6..8d4781e3c8d0 100644
--- a/nixos/modules/programs/bash/ls-colors.nix
+++ b/nixos/modules/programs/bash/ls-colors.nix
@@ -14,8 +14,8 @@ in
       default = true;
     };
     programs.bash.lsColorsFile = lib.mkOption {
-      type = lib.types.path;
-      default = "";
+      type = lib.types.nullOr lib.types.path;
+      default = null;
       example = lib.literalExpression "\${pkgs.dircolors-solarized}/ansi-dark";
       description = "Alternative colorscheme for ls colors";
     };
@@ -23,7 +23,9 @@ in
 
   config = lib.mkIf enable {
     programs.bash.promptPluginInit = ''
-      eval "$(${pkgs.coreutils}/bin/dircolors -b ${config.programs.bash.lsColorsFile})"
+      eval "$(${pkgs.coreutils}/bin/dircolors -b ${
+        lib.optionalString (config.programs.bash.lsColorsFile != null) config.programs.bash.lsColorsFile
+      })"
     '';
   };
 }
