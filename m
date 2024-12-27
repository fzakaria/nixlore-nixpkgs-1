From: "Alexey Matskevich" <45947106+AlexeyMatskevich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/web-apps/immich.nix
Date: Fri, 27 Dec 2024 16:10:07 +0000
Message-ID: <368575.patch.a0757cba028d@nixpkgs.nixlore.dev>
In-Reply-To: <368575@nixpkgs.nixlore.dev>
References: <368575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368575/commits/a0757cba028d45f3b41ae1b8dc8bbf5f3ab5f062
X-GitHub-Login: AlexeyMatskevich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/services/web-apps/immich.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index 48da59940980..875270dc6443 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -253,7 +253,7 @@ in
       in
       [
         ''
-          ${lib.getExe' config.services.postgresql.package "psql"} -p "${cfg.database.port}" -d "${cfg.database.name}" -f "${sqlFile}"
+          ${lib.getExe' config.services.postgresql.package "psql"} -p "${toString cfg.database.port}" -d "${cfg.database.name}" -f "${sqlFile}"
         ''
       ];
 
