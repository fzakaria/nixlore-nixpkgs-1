From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/emacs: use full path in EDITOR environment variable
Date: Sun, 12 May 2024 19:48:23 +0000
Message-ID: <311157.patch.65a97f90ea0c@nixpkgs.nixlore.dev>
In-Reply-To: <311157@nixpkgs.nixlore.dev>
References: <311157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311157/commits/65a97f90ea0cde062fff3e01202c31c6edbf0388
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/editors/emacs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
index 35f257cee1e3..25bd72b96085 100644
--- a/nixos/modules/services/editors/emacs.nix
+++ b/nixos/modules/services/editors/emacs.nix
@@ -85,7 +85,7 @@ in
 
     environment.systemPackages = [ cfg.package editorScript ];
 
-    environment.variables.EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "emacseditor");
+    environment.variables.EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "/run/current-system/sw/bin/emacseditor");
   };
 
   meta.doc = ./emacs.md;
