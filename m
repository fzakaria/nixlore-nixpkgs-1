From: "William P" <me@williamtpeebles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add network-online dependency to netclient module to get rid of warning
Date: Sun, 05 Jan 2025 22:21:46 +0000
Message-ID: <371276.patch.391398af520e@nixpkgs.nixlore.dev>
In-Reply-To: <371276@nixpkgs.nixlore.dev>
References: <371276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371276/commits/391398af520e8ff1b7ec854c42bb9f268af3b91d
X-GitHub-Login: dubyatp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/netclient.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/netclient.nix b/nixos/modules/services/networking/netclient.nix
index 1c3336fd19c6..8a81ded9e367 100644
--- a/nixos/modules/services/networking/netclient.nix
+++ b/nixos/modules/services/networking/netclient.nix
@@ -18,6 +18,7 @@ in
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     systemd.services.netclient = {
+      wants = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
       after = [ "network-online.target" ];
       description = "Netclient Daemon";
