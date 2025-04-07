From: "Edward Hesketh" <inbox@edwardh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ncps: wait for network-online, remove failing assertion
Date: Mon, 07 Apr 2025 19:46:08 +0000
Message-ID: <396901.patch.414b7c5a0131@nixpkgs.nixlore.dev>
In-Reply-To: <396901@nixpkgs.nixlore.dev>
References: <396901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396901/commits/414b7c5a0131bf075bc81a4103035d057e2070c0
X-GitHub-Login: headblockhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Start after network-online as ncps requires all upstreams to be online
  and reachable when starting
- Remove a bad assertion causing failures at eval time when using
  secrets management systems
---
 nixos/modules/services/networking/ncps.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/networking/ncps.nix b/nixos/modules/services/networking/ncps.nix
index 12b51bf05217..d29a24445ae7 100644
--- a/nixos/modules/services/networking/ncps.nix
+++ b/nixos/modules/services/networking/ncps.nix
@@ -206,11 +206,6 @@ in
         assertion = cfg.cache.lru.schedule == null || cfg.cache.maxSize != null;
         message = "You must specify config.ncps.cache.lru.schedule when config.ncps.cache.maxSize is set";
       }
-
-      {
-        assertion = cfg.cache.secretKeyPath == null || (builtins.pathExists cfg.cache.secretKeyPath);
-        message = "config.ncps.cache.secresecretKeyPath=${cfg.cache.secretKeyPath} must exist but does not";
-      }
     ];
 
     users.users.ncps = {
@@ -245,7 +240,8 @@ in
     systemd.services.ncps = {
       description = "ncps binary cache proxy service";
 
-      after = [ "network.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
 
       preStart = ''
