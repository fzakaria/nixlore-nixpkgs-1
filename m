From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/clatd: use `clat-dev` if it exists in settings
Date: Thu, 21 Nov 2024 02:57:43 +0000
Message-ID: <357749.patch.4f9938df9a74@nixpkgs.nixlore.dev>
In-Reply-To: <357749@nixpkgs.nixlore.dev>
References: <357749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357749/commits/4f9938df9a74a527e651e56f9325a9997941b673
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, fallback to the default interface name `clat`.
---
 nixos/modules/services/networking/clatd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/clatd.nix b/nixos/modules/services/networking/clatd.nix
index f58a1ca4f8a6..8c7f8e76feff 100644
--- a/nixos/modules/services/networking/clatd.nix
+++ b/nixos/modules/services/networking/clatd.nix
@@ -86,7 +86,7 @@ in
         type = "basic";
         # https://github.com/toreanderson/clatd/blob/master/scripts/clatd.networkmanager
         source = pkgs.writeShellScript "restart-clatd" ''
-          [ "$DEVICE_IFACE" = "clat" ] && exit 0
+          [ "$DEVICE_IFACE" = "${cfg.settings.clat-dev or "clat"}" ] && exit 0
           [ "$2" != "up" ] && [ "$2" != "down" ] && exit 0
           ${pkgs.systemd}/bin/systemctl restart clatd.service
         '';
