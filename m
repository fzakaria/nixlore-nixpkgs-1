From: "ProminentRetail" <me@jakepark.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/git: add prompt.enable
Date: Thu, 07 Dec 2023 14:07:05 +0000
Message-ID: <272689.patch.1c5370bd10ac@nixpkgs.nixlore.dev>
In-Reply-To: <272689@nixpkgs.nixlore.dev>
References: <272689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272689/commits/1c5370bd10ac31dc9ce969ef2e90f7856be6fcdb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2db2f446c27b7be976822cf4d502857a0f522b2f)
---
 nixos/modules/programs/git.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
index 4e271a8c134b..710dee349d59 100644
--- a/nixos/modules/programs/git.nix
+++ b/nixos/modules/programs/git.nix
@@ -58,6 +58,10 @@ in
         '';
       };
 
+      prompt = {
+        enable = mkEnableOption "automatically sourcing git-prompt.sh. This does not change $PS1; it simply provides relevant utility functions";
+      };
+
       lfs = {
         enable = mkEnableOption (lib.mdDoc "git-lfs");
 
@@ -89,6 +93,11 @@ in
         };
       };
     })
+    (mkIf (cfg.enable && cfg.prompt.enable) {
+      environment.interactiveShellInit = ''
+        source ${cfg.package}/share/bash-completion/completions/git-prompt.sh
+      '';
+    })
   ];
 
   meta.maintainers = with maintainers; [ figsoda ];
