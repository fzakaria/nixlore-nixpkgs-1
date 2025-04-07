From: "Vincent Breitmoser" <look@my.amazin.horse>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] centrifugo: fix ldflags paths and nixos test for v6
Date: Mon, 07 Apr 2025 13:37:05 +0000
Message-ID: <396824.patch.10c071b1079a@nixpkgs.nixlore.dev>
In-Reply-To: <396824@nixpkgs.nixlore.dev>
References: <396824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396824/commits/10c071b1079a2d2ba5f1849816c6c515adf97288
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/centrifugo.nix             | 17 +++++++++--------
 pkgs/by-name/ce/centrifugo/package.nix |  6 +++---
 2 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/centrifugo.nix b/nixos/tests/centrifugo.nix
index 8ad44a011663..51afeb3dee76 100644
--- a/nixos/tests/centrifugo.nix
+++ b/nixos/tests/centrifugo.nix
@@ -21,12 +21,15 @@ in
           services.centrifugo = {
             enable = true;
             settings = {
-              inherit name;
-              port = centrifugoPort;
-              # See https://centrifugal.dev/docs/server/engines#redis-sharding
-              engine = "redis";
-              # Connect to local Redis shard via Unix socket.
-              redis_address =
+              node = {
+                inherit name;
+              };
+              http_server.port = centrifugoPort;
+              http_api.insecure = true;
+              usage_stats.disabled = true;
+
+              engine.type = "redis";
+              engine.redis.address =
                 let
                   toRedisAddresses = map (name: "${name}:${toString redisPort}");
                 in
@@ -35,8 +38,6 @@ in
                   "unix://${config.services.redis.servers.centrifugo.unixSocket}"
                 ]
                 ++ toRedisAddresses (lib.drop (index + 1) nodes);
-              usage_stats_disable = true;
-              api_insecure = true;
             };
             extraGroups = [
               config.services.redis.servers.centrifugo.user
diff --git a/pkgs/by-name/ce/centrifugo/package.nix b/pkgs/by-name/ce/centrifugo/package.nix
index 44c8139c955e..07ed329661d1 100644
--- a/pkgs/by-name/ce/centrifugo/package.nix
+++ b/pkgs/by-name/ce/centrifugo/package.nix
@@ -30,9 +30,9 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=github.com/centrifugal/centrifugo/v5/internal/build.Version=${version}"
-    "-X=github.com/centrifugal/centrifugo/v5/internal/build.UsageStatsEndpoint=${statsEndpoint}"
-    "-X=github.com/centrifugal/centrifugo/v5/internal/build.UsageStatsToken=${statsToken}"
+    "-X=github.com/centrifugal/centrifugo/v6/internal/build.Version=${version}"
+    "-X=github.com/centrifugal/centrifugo/v6/internal/build.UsageStatsEndpoint=${statsEndpoint}"
+    "-X=github.com/centrifugal/centrifugo/v6/internal/build.UsageStatsToken=${statsToken}"
   ];
 
   excludedPackages = [
