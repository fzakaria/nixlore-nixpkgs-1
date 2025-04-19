From: "bornav" <borna.vincek1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Made service restart after 5s
Date: Sat, 19 Apr 2025 11:48:45 +0000
Message-ID: <400053.patch.43ead788f973@nixpkgs.nixlore.dev>
In-Reply-To: <400053@nixpkgs.nixlore.dev>
References: <400053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400053/commits/43ead788f9734b9414f76303387331cbeab61c95
X-GitHub-Login: bornav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/headscale.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index bd17f005f69b..48a83988597a 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -629,6 +629,7 @@ in
         in
         {
           Restart = "always";
+          RestartSec = "5s";
           Type = "simple";
           User = cfg.user;
           Group = cfg.group;
