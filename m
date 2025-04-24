From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gancio: properly quote
Date: Thu, 24 Apr 2025 23:28:31 +0000
Message-ID: <401581.patch.95afdf2b4971@nixpkgs.nixlore.dev>
In-Reply-To: <401581@nixpkgs.nixlore.dev>
References: <401581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401581/commits/95afdf2b4971eda2e953bb3dca24f8d4faf49fbc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Wroclaw <wroclaw223@outlook.com>
---
 nixos/modules/services/web-apps/gancio.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index 80982762d144..aec066112132 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -174,7 +174,7 @@ in
         if [[ "$USER" != ${cfg.user} ]]; then
           sudo="exec /run/wrappers/bin/sudo -u ${cfg.user}"
         fi
-        $sudo ${lib.getExe cfg.package} ''${@:--help}
+        $sudo ${lib.getExe cfg.package} "''${@:--help}"
         ' > $out/bin/gancio
         chmod +x $out/bin/gancio
       '')
