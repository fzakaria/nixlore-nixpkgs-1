From: =?utf-8?q?Daniel_H=C3=B6xtermann?= <daniel@hxtm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tmux: fix historyLimit when used with newSession
Date: Sun, 28 Jul 2024 19:22:09 +0000
Message-ID: <330715.patch.12e6440b4659@nixpkgs.nixlore.dev>
In-Reply-To: <330715@nixpkgs.nixlore.dev>
References: <330715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330715/commits/12e6440b465941363375a1a7c166cecc59533cf2
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `history-limit` appears after `new-session` it does not have any
effect.
---
 nixos/modules/programs/tmux.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/tmux.nix b/nixos/modules/programs/tmux.nix
index 247b1c7f62df..a157bedc8aae 100644
--- a/nixos/modules/programs/tmux.nix
+++ b/nixos/modules/programs/tmux.nix
@@ -16,6 +16,7 @@ let
     set  -g default-terminal "${cfg.terminal}"
     set  -g base-index      ${toString cfg.baseIndex}
     setw -g pane-base-index ${toString cfg.baseIndex}
+    set  -g history-limit   ${toString cfg.historyLimit}
 
     ${optionalString cfg.newSession "new-session"}
 
@@ -50,7 +51,6 @@ let
     setw -g aggressive-resize ${boolToStr cfg.aggressiveResize}
     setw -g clock-mode-style  ${if cfg.clock24 then "24" else "12"}
     set  -s escape-time       ${toString cfg.escapeTime}
-    set  -g history-limit     ${toString cfg.historyLimit}
 
     ${cfg.extraConfigBeforePlugins}
 
