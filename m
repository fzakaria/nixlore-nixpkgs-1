From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/homebox: remove 'network.target' dependency
Date: Mon, 07 Apr 2025 20:49:48 +0000
Message-ID: <396915.patch.2830bf83f8f2@nixpkgs.nixlore.dev>
In-Reply-To: <396915@nixpkgs.nixlore.dev>
References: <396915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396915/commits/2830bf83f8f2098bd265ed010e127d9d4392d360
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/homebox.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
index 69faba644fea..e8724dcdd301 100644
--- a/nixos/modules/services/web-apps/homebox.nix
+++ b/nixos/modules/services/web-apps/homebox.nix
@@ -52,7 +52,6 @@ in
       HBOX_MODE = mkDefault "production";
     };
     systemd.services.homebox = {
-      after = [ "network.target" ];
       environment = cfg.settings;
       serviceConfig = {
         User = "homebox";
