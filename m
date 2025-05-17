From: "DoctorDalek1963" <dyson.dyson@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/stash: fix mutableSettings logic
Date: Sat, 17 May 2025 23:44:54 +0000
Message-ID: <408198.patch.7dcad49a3007@nixpkgs.nixlore.dev>
In-Reply-To: <408198@nixpkgs.nixlore.dev>
References: <408198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408198/commits/7dcad49a3007f2fc7bd3795b9ffa2abadf1a3d4a
X-GitHub-Login: DoctorDalek1963
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes services.stash.mutableSettings so that it makes sense. The logic
was previously backwards and the settings would be overriden if
mutableSettings was true.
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
