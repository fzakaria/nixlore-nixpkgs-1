From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/redis: default to Valkey
Date: Thu, 20 Mar 2025 08:54:19 +0000
Message-ID: <391514.patch.a5f00c0f2dce@nixpkgs.nixlore.dev>
In-Reply-To: <391514@nixpkgs.nixlore.dev>
References: <391514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391514/commits/a5f00c0f2dcee1d2ea696e634f24ed6a8761b474
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream Redis 7.2 will be out of support as soon as 8.0 is out[1],
so switch to a fork that's actually open source and actually maintained.

[0]: https://github.com/redis/redis/discussions/13536
---
 nixos/modules/services/databases/redis.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index b542e94bf80d..96e1ad71705e 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -51,7 +51,7 @@ in {
   options = {
 
     services.redis = {
-      package = lib.mkPackageOption pkgs "redis" { };
+      package = lib.mkPackageOption pkgs "valkey" { };
 
       vmOverCommit = lib.mkEnableOption ''
         set `vm.overcommit_memory` sysctl to 1
