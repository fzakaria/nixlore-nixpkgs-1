From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/paperless: add system-paperless.slice
Date: Thu, 12 Sep 2024 00:31:08 +0000
Message-ID: <341278.patch.79e130c7b834@nixpkgs.nixlore.dev>
In-Reply-To: <341278@nixpkgs.nixlore.dev>
References: <341278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341278/commits/79e130c7b8343b4af857c672f4123b0b55116515
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non-breaking change.

Part of #279915.
---
 nixos/modules/services/misc/paperless.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index f03d8f5db551..7cb95a2534cf 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -40,8 +40,9 @@ let
     exec ${cfg.package}/bin/paperless-ngx "$@"
   '';
 
-  # Secure the services
   defaultServiceConfig = {
+    Slice = "system-paperless.slice";
+    # Secure the services
     ReadWritePaths = [
       cfg.consumptionDir
       cfg.dataDir
@@ -232,6 +233,11 @@ in
   config = mkIf cfg.enable {
     services.redis.servers.paperless.enable = mkIf enableRedis true;
 
+    systemd.slices.system-paperless = {
+      description = "Paperless slice";
+      documentation = [ "https://paperless.readthedocs.io" ];
+    };
+
     systemd.tmpfiles.settings."10-paperless" = let
       defaultRule = {
         inherit (cfg) user;
