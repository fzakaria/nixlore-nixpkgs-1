From: "nu-nu-ko" <153512689+nu-nu-ko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/navidrome: use lib.getExe
Date: Tue, 13 Feb 2024 23:18:41 +0000
Message-ID: <288687.patch.da8cdc2782ad@nixpkgs.nixlore.dev>
In-Reply-To: <288687@nixpkgs.nixlore.dev>
References: <288687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288687/commits/da8cdc2782adf9cc519575717b74cc37ae833342
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/navidrome.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index 595c86908a48..547ef7885113 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -59,7 +59,7 @@ in
 
   config =
     let
-      inherit (lib) mkIf optional;
+      inherit (lib) mkIf optional getExe;
     in
     mkIf cfg.enable {
       systemd.services.navidrome = {
@@ -68,7 +68,7 @@ in
         wantedBy = [ "multi-user.target" ];
         serviceConfig = {
           ExecStart = ''
-            ${cfg.package}/bin/navidrome --configfile ${settingsFormat.generate "navidrome.json" cfg.settings}
+            ${getExe cfg.package} --configfile ${settingsFormat.generate "navidrome.json" cfg.settings}
           '';
           User = cfg.user;
           Group = cfg.group;
