From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/fzf: add package option
Date: Wed, 10 Apr 2024 20:35:47 +0000
Message-ID: <303201.patch.57d97466c647@nixpkgs.nixlore.dev>
In-Reply-To: <303201@nixpkgs.nixlore.dev>
References: <303201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303201/commits/57d97466c647ce96343ff7a0d91e2da97eac1831
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fzf.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
index d0ccad4c1abf..87915934099b 100644
--- a/nixos/modules/programs/fzf.nix
+++ b/nixos/modules/programs/fzf.nix
@@ -4,7 +4,7 @@ let
   inherit (lib) maintainers;
   inherit (lib.meta) getExe;
   inherit (lib.modules) mkIf mkRemovedOptionModule;
-  inherit (lib.options) mkEnableOption;
+  inherit (lib.options) mkEnableOption mkPackageOption;
   inherit (lib.strings) optionalString;
 
   cfg = config.programs.fzf;
@@ -23,23 +23,27 @@ in
   ];
 
   options = {
-    programs.fzf.enable = mkEnableOption "fuzzy completion with fzf and keybindings";
+    programs.fzf = {
+      enable = mkEnableOption "fuzzy completion with fzf and keybindings";
+
+      package = mkPackageOption pkgs "fzf" { };
+    };
   };
 
   config = mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.fzf ];
+    environment.systemPackages = [ cfg.package ];
 
     programs.bash.interactiveShellInit = ''
-      eval "$(${getExe pkgs.fzf} --bash)"
+      eval "$(${getExe cfg.package} --bash)"
     '';
 
     programs.fish.interactiveShellInit = ''
-      ${getExe pkgs.fzf} --fish | source
+      ${getExe cfg.package} --fish | source
     '';
 
     programs.zsh = {
       interactiveShellInit = optionalString (!config.programs.zsh.ohMyZsh.enable) ''
-        eval "$(${getExe pkgs.fzf} --zsh)"
+        eval "$(${getExe cfg.package} --zsh)"
       '';
 
       ohMyZsh.plugins = mkIf (config.programs.zsh.ohMyZsh.enable) [ "fzf" ];
