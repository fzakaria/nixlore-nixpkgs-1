From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/gancio: add missing quotes to cli command, remove erroneous dash
Date: Tue, 08 Apr 2025 19:14:09 +0000
Message-ID: <397194.patch.57818dff0af5@nixpkgs.nixlore.dev>
In-Reply-To: <397194@nixpkgs.nixlore.dev>
References: <397194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397194/commits/57818dff0af5a80d9bc412bcbc53783ad70cd983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/gancio.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
index 230e93737fdb..4625561b8782 100644
--- a/nixos/modules/services/web-apps/gancio.nix
+++ b/nixos/modules/services/web-apps/gancio.nix
@@ -174,10 +174,10 @@ in
     environment.systemPackages = [
       (pkgs.runCommand "gancio" { } ''
         mkdir -p $out/bin
-        echo "#!${pkgs.runtimeShell}
-          cd /var/lib/gancio/
-          exec ${lib.getExe cfg.package} ''${1:---help}
-        " > $out/bin/gancio
+        echo '#!${pkgs.runtimeShell}
+        cd /var/lib/gancio/
+        exec ${lib.getExe cfg.package} ''${1:--help}
+        ' > $out/bin/gancio
         chmod +x $out/bin/gancio
       '')
     ];
