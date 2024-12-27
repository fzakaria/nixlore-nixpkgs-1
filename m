From: "Alexey Matskevich" <45947106+AlexeyMatskevich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Use database port for psql immich.nix
Date: Fri, 27 Dec 2024 16:10:06 +0000
Message-ID: <368575.patch.21d528faab04@nixpkgs.nixlore.dev>
In-Reply-To: <368575@nixpkgs.nixlore.dev>
References: <368575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368575/commits/21d528faab043e7589b999140223d2fa26623ff6
X-GitHub-Login: AlexeyMatskevich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/immich.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index fa80c47305ba..48da59940980 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -253,7 +253,7 @@ in
       in
       [
         ''
-          ${lib.getExe' config.services.postgresql.package "psql"} -d "${cfg.database.name}" -f "${sqlFile}"
+          ${lib.getExe' config.services.postgresql.package "psql"} -p "${cfg.database.port}" -d "${cfg.database.name}" -f "${sqlFile}"
         ''
       ];
 
