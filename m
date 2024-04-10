From: "Sebastian Sellmeier" <mail@sebastian-sellmeier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fzf: Fix shell-completion overrides existing interactiveShellInit (fixes #303195)
Date: Wed, 10 Apr 2024 20:51:13 +0000
Message-ID: <303205.patch.ddc815f72e2b@nixpkgs.nixlore.dev>
In-Reply-To: <303205@nixpkgs.nixlore.dev>
References: <303205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303205/commits/ddc815f72e2b46c8c667b4886bf105f215ed92e0
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fzf.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
index 05e39c43c11b..cc0cf9a63d78 100644
--- a/nixos/modules/programs/fzf.nix
+++ b/nixos/modules/programs/fzf.nix
@@ -25,18 +25,18 @@ in
   config = mkIf cfg.enable {
     environment.systemPackages = [ pkgs.fzf ];
 
-    programs.bash.interactiveShellInit = ''
+    programs.bash.interactiveShellInit = lib.mkAfter ''
       eval "$(${getExe pkgs.fzf} --bash)"
     '';
 
-    programs.fish.interactiveShellInit = ''
+    programs.fish.interactiveShellInit = lib.mkAfter ''
       ${getExe pkgs.fzf} --fish | source
     '';
 
     programs.zsh = {
-      interactiveShellInit = optionalString (!config.programs.zsh.ohMyZsh.enable) ''
+      interactiveShellInit = lib.mkAfter (optionalString (!config.programs.zsh.ohMyZsh.enable) ''
         eval "$(${getExe pkgs.fzf} --zsh)"
-      '';
+      '');
 
       ohMyZsh.plugins = mkIf (config.programs.zsh.ohMyZsh.enable) [ "fzf" ];
     };
