From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/iftop: improve description, use lib.getExe
Date: Tue, 19 Nov 2024 10:04:15 +0000
Message-ID: <357214.patch.75ea3ad5b09f@nixpkgs.nixlore.dev>
In-Reply-To: <357214@nixpkgs.nixlore.dev>
References: <357214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357214/commits/75ea3ad5b09f3027a9c866dca5b77d1251383ba0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4fae28967bbc2c04a48066891c01bfb1c798fc98)
---
 nixos/modules/programs/iftop.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/iftop.nix b/nixos/modules/programs/iftop.nix
index d6e56c8fded6..8118fb232c6e 100644
--- a/nixos/modules/programs/iftop.nix
+++ b/nixos/modules/programs/iftop.nix
@@ -4,7 +4,7 @@ let
   cfg = config.programs.iftop;
 in {
   options = {
-    programs.iftop.enable = lib.mkEnableOption "iftop + setcap wrapper";
+    programs.iftop.enable = lib.mkEnableOption "iftop and setcap wrapper for it";
   };
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ pkgs.iftop ];
@@ -12,7 +12,7 @@ in {
       owner = "root";
       group = "root";
       capabilities = "cap_net_raw+p";
-      source = "${pkgs.iftop}/bin/iftop";
+      source = lib.getExe pkgs.iftop;
     };
   };
 }
