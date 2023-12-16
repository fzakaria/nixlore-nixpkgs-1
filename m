From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/winbox: add missing `environment.systemPackages`
Date: Sat, 16 Dec 2023 09:10:18 +0000
Message-ID: <274670.patch.8da07755dec8@nixpkgs.nixlore.dev>
In-Reply-To: <274670@nixpkgs.nixlore.dev>
References: <274670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274670/commits/8da07755dec8321670400aa424b040443e157d97
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/winbox.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/winbox.nix b/nixos/modules/programs/winbox.nix
index 6af299d52009..1337f57839b0 100644
--- a/nixos/modules/programs/winbox.nix
+++ b/nixos/modules/programs/winbox.nix
@@ -18,6 +18,7 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
     networking.firewall.allowedUDPPorts = lib.optionals cfg.openFirewall [ 5678 ];
   };
 }
