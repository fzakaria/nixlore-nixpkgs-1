From: "Victor B." <39555268+victorbnl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tp-auto-kbbl: enable upower service
Date: Fri, 07 Mar 2025 19:53:13 +0000
Message-ID: <388006.patch.bb9f3ae6eda5@nixpkgs.nixlore.dev>
In-Reply-To: <388006@nixpkgs.nixlore.dev>
References: <388006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388006/commits/bb9f3ae6eda572c9557085f76a6aa0bdc29c4795
X-GitHub-Login: marie-bnl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/tp-auto-kbbl.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/tp-auto-kbbl.nix b/nixos/modules/services/misc/tp-auto-kbbl.nix
index 6db22e5aa840..2af0521b848a 100644
--- a/nixos/modules/services/misc/tp-auto-kbbl.nix
+++ b/nixos/modules/services/misc/tp-auto-kbbl.nix
@@ -37,6 +37,8 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
 
+    services.upower.enable = true;
+
     systemd.services.tp-auto-kbbl = {
       serviceConfig = {
         ExecStart = lib.concatStringsSep " " (
