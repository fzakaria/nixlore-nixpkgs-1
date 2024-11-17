From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] nixos/archisteamfarm: remove dataDir fallback
Date: Sun, 17 Nov 2024 15:20:45 +0000
Message-ID: <356732.patch.4255d7a658c0@nixpkgs.nixlore.dev>
In-Reply-To: <356732@nixpkgs.nixlore.dev>
References: <356732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356732/commits/4255d7a658c0b247588f38a64b96eaa7b74f8357
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scheduled for 24.11.

Added in #272147.
---
 nixos/modules/services/games/archisteamfarm.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
index 630329175968..77a64a4b426d 100644
--- a/nixos/modules/services/games/archisteamfarm.nix
+++ b/nixos/modules/services/games/archisteamfarm.nix
@@ -164,9 +164,6 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    # TODO: drop with 24.11
-    services.archisteamfarm.dataDir = lib.mkIf (lib.versionAtLeast config.system.stateVersion "24.05") (lib.mkDefault "/var/lib/asf");
-
     users = {
       users.archisteamfarm = {
         home = cfg.dataDir;
