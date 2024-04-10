From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/fzf: remove top-level `with lib;`
Date: Wed, 10 Apr 2024 20:35:46 +0000
Message-ID: <303201.patch.21dd5bd79c8a@nixpkgs.nixlore.dev>
In-Reply-To: <303201@nixpkgs.nixlore.dev>
References: <303201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303201/commits/21dd5bd79c8a4f5ad93c307b509fe55aa060d0a7
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fzf.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
index e4c17b6ea3c2..d0ccad4c1abf 100644
--- a/nixos/modules/programs/fzf.nix
+++ b/nixos/modules/programs/fzf.nix
@@ -1,18 +1,22 @@
 { pkgs, config, lib, ... }:
 
-with lib;
-
 let
+  inherit (lib) maintainers;
+  inherit (lib.meta) getExe;
+  inherit (lib.modules) mkIf mkRemovedOptionModule;
+  inherit (lib.options) mkEnableOption;
+  inherit (lib.strings) optionalString;
+
   cfg = config.programs.fzf;
 
 in
 {
   imports = [
-    (lib.mkRemovedOptionModule [ "programs" "fzf" "keybindings" ] ''
+    (mkRemovedOptionModule [ "programs" "fzf" "keybindings" ] ''
       Use "programs.fzf.enable" instead; due to fzf upstream changes, it's not possible to load shell-completion and keybindings separately.
       If you want to change/disable certain keybindings, please check the fzf documentation.
     '')
-    (lib.mkRemovedOptionModule [ "programs" "fzf" "fuzzyCompletion" ] ''
+    (mkRemovedOptionModule [ "programs" "fzf" "fuzzyCompletion" ] ''
       Use "programs.fzf.enable" instead; due to fzf upstream changes, it's not possible to load shell-completion and keybindings separately.
       If you want to change/disable certain keybindings, please check the fzf documentation.
     '')
