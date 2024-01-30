From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Make services.archisteamfarm.bots.*.passwordFile Nullable
Date: Tue, 30 Jan 2024 10:26:24 +0000
Message-ID: <284978.patch.9ba98051cac4@nixpkgs.nixlore.dev>
In-Reply-To: <284978@nixpkgs.nixlore.dev>
References: <284978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284978/commits/9ba98051cac4a256cec96b072bc51bcf49a11ab5
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds support for alternate password specification methods, such as through the web-ui.
---
 nixos/modules/services/games/archisteamfarm.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
index 293e341bef38..1e3a67781591 100644
--- a/nixos/modules/services/games/archisteamfarm.nix
+++ b/nixos/modules/services/games/archisteamfarm.nix
@@ -20,10 +20,11 @@ let
   mkBot = n: c:
     format.generate "${n}.json" (c.settings // {
       SteamLogin = if c.username == "" then n else c.username;
+      Enabled = c.enabled;
+    } // lib.optionalAttrs (c.passwordFile != null) {
       SteamPassword = c.passwordFile;
       # sets the password format to file (https://github.com/JustArchiNET/ArchiSteamFarm/wiki/Security#file)
       PasswordFormat = 4;
-      Enabled = c.enabled;
     });
 in
 {
@@ -127,7 +128,8 @@ in
             default = "";
           };
           passwordFile = lib.mkOption {
-            type = lib.types.path;
+            type = with lib.types; nullOr path;
+            default = null;
             description = lib.mdDoc "Path to a file containing the password. The file must be readable by the `archisteamfarm` user/group.";
           };
           enabled = lib.mkOption {
