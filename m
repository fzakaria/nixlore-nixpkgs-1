From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gancio: fix cli not passing all args
Date: Thu, 24 Apr 2025 23:28:30 +0000
Message-ID: <401581.patch.3a5c613ce2f3@nixpkgs.nixlore.dev>
In-Reply-To: <401581@nixpkgs.nixlore.dev>
References: <401581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401581/commits/3a5c613ce2f3cec13da588d76e6ed86ea5cd2151
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/gancio.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index c7e10a6e0bf4..80982762d144 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -174,7 +174,7 @@ in
         if [[ "$USER" != ${cfg.user} ]]; then
           sudo="exec /run/wrappers/bin/sudo -u ${cfg.user}"
         fi
-        $sudo ${lib.getExe cfg.package} ''${1:--help}
+        $sudo ${lib.getExe cfg.package} ''${@:--help}
         ' > $out/bin/gancio
         chmod +x $out/bin/gancio
       '')
