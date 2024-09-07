From: "Tristan" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/redis: set vm.overcommit_memory using mkDefault
Date: Sat, 07 Sep 2024 02:34:26 +0000
Message-ID: <340238.patch.222d0340c12a@nixpkgs.nixlore.dev>
In-Reply-To: <340238@nixpkgs.nixlore.dev>
References: <340238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340238/commits/222d0340c12a47841320f6d2988dc5b1272838c0
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This setting is unconditionally set to 1 in the installation device profile which prevents you from enable redis when creating a vm image with nixos-generators for example.
---
 nixos/modules/services/databases/redis.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index 7a3f408aa98e..fcb7d7a7709d 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -306,7 +306,7 @@ in {
     }) enabledServers);
 
     boot.kernel.sysctl = mkIf cfg.vmOverCommit {
-      "vm.overcommit_memory" = "1";
+      "vm.overcommit_memory" = mkDefault "1";
     };
 
     networking.firewall.allowedTCPPorts = concatMap (conf:
