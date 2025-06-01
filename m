From: "DoctorDalek1963" <dyson.dyson@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stash: fix mutableSettings logic
Date: Sun, 01 Jun 2025 01:39:41 +0000
Message-ID: <412800.patch.1c2dbee288d5@nixpkgs.nixlore.dev>
In-Reply-To: <412800@nixpkgs.nixlore.dev>
References: <412800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412800/commits/1c2dbee288d5f73c9dd7528da9b3d258b2d26cd1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes services.stash.mutableSettings so that it makes sense. The logic
was previously backwards and the settings would be overriden if
mutableSettings was true.

(cherry picked from commit 7dcad49a3007f2fc7bd3795b9ffa2abadf1a3d4a)
---
 nixos/modules/services/web-apps/stash.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 47f66edb7ddb..fdd01140cd7d 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -512,7 +512,7 @@ in
           ExecStartPre = pkgs.writers.writeBash "stash-setup.bash" (
             ''
               install -d ${cfg.settings.generated}
-              if [[ ! -z "${toString cfg.mutableSettings}" || ! -f ${cfg.dataDir}/config.yml ]]; then
+              if [[ -z "${toString cfg.mutableSettings}" || ! -f ${cfg.dataDir}/config.yml ]]; then
                 env \
                   password=$(< ${cfg.passwordFile}) \
                   jwtSecretKeyFile=$(< ${cfg.jwtSecretKeyFile}) \
