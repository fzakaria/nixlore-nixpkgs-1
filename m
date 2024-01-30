From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update description for services.archisteamfarm.bots.*.passwordFile
Date: Tue, 30 Jan 2024 10:26:25 +0000
Message-ID: <284978.patch.d14dac5cde10@nixpkgs.nixlore.dev>
In-Reply-To: <284978@nixpkgs.nixlore.dev>
References: <284978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284978/commits/d14dac5cde10aa2e9fc70544d9c0fccaf2b1d110
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds note about omitting or setting to null to provide the password through the web-ui.
---
 nixos/modules/services/games/archisteamfarm.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
index 1e3a67781591..c00ae8116b39 100644
--- a/nixos/modules/services/games/archisteamfarm.nix
+++ b/nixos/modules/services/games/archisteamfarm.nix
@@ -130,7 +130,10 @@ in
           passwordFile = lib.mkOption {
             type = with lib.types; nullOr path;
             default = null;
-            description = lib.mdDoc "Path to a file containing the password. The file must be readable by the `archisteamfarm` user/group.";
+            description = lib.mdDoc ''
+              Path to a file containing the password. The file must be readable by the `archisteamfarm` user/group.
+              Omit or set to null to provide the password a different way, such as through the web-ui.
+            '';
           };
           enabled = lib.mkOption {
             type = lib.types.bool;
