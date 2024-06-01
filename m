From: "michaelBelsanti" <quasigod-io@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/espanso: fix espanso options
Date: Sat, 01 Jun 2024 22:01:47 +0000
Message-ID: <316519.patch.7f447ce0f883@nixpkgs.nixlore.dev>
In-Reply-To: <316519@nixpkgs.nixlore.dev>
References: <316519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316519/commits/7f447ce0f88323cc61ce43e538a62379baa2b608
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/espanso.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
index a9b15b265945..a6b8a078247b 100644
--- a/nixos/modules/services/desktops/espanso.nix
+++ b/nixos/modules/services/desktops/espanso.nix
@@ -15,7 +15,6 @@ in {
   };
 
   config = mkIf cfg.enable {
-    services.espanso.package = mkIf cfg.wayland pkgs.espanso-wayland;
     systemd.user.services.espanso = {
       description = "Espanso daemon";
       serviceConfig = {
