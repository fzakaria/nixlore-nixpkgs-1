From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/gancio: exec into configured user with cli
Date: Tue, 08 Apr 2025 19:14:10 +0000
Message-ID: <397194.patch.79178cc661cc@nixpkgs.nixlore.dev>
In-Reply-To: <397194@nixpkgs.nixlore.dev>
References: <397194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397194/commits/79178cc661cca0a59638d17dda44d6528aa65c4f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/gancio.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index 4625561b8782..ea02c7aafd51 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -176,7 +176,11 @@ in
         mkdir -p $out/bin
         echo '#!${pkgs.runtimeShell}
         cd /var/lib/gancio/
-        exec ${lib.getExe cfg.package} ''${1:--help}
+        sudo=exec
+        if [[ "$USER" != ${cfg.user} ]]; then
+          sudo="exec /run/wrappers/bin/sudo -u ${cfg.user}"
+        fi
+        $sudo ${lib.getExe cfg.package} ''${1:--help}
         ' > $out/bin/gancio
         chmod +x $out/bin/gancio
       '')
