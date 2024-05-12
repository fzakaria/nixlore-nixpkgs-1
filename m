From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vim: use full path in EDITOR environment variable
Date: Sun, 12 May 2024 17:05:18 +0000
Message-ID: <311114.patch.dd35cbba6021@nixpkgs.nixlore.dev>
In-Reply-To: <311114@nixpkgs.nixlore.dev>
References: <311114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311114/commits/dd35cbba6021f761fffb478d82ac0a1bce119a73
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/vim.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
index 8232340ddebb..e9fdaf1ca6d2 100644
--- a/nixos/modules/programs/vim.nix
+++ b/nixos/modules/programs/vim.nix
@@ -20,6 +20,8 @@ in {
 
   config = lib.mkIf cfg.defaultEditor {
     environment.systemPackages = [ cfg.package ];
-    environment.variables = { EDITOR = lib.mkOverride 900 "vim"; };
+    environment.variables = {
+      EDITOR = lib.mkOverride 900 "/run/current-system/sw/bin/vim";
+    };
   };
 }
