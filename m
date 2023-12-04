From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Change updateScript pointer
Date: Mon, 04 Dec 2023 13:17:55 +0000
Message-ID: <272033.patch.7355def3aeb0@nixpkgs.nixlore.dev>
In-Reply-To: <272033@nixpkgs.nixlore.dev>
References: <272033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272033/commits/7355def3aeb06277f5fd8c576b79de977ad5303d
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix
index 46461a0e4b7a..125c3dd4abf5 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix
@@ -32,7 +32,7 @@ let plat = stdenvNoCC.hostPlatform.system; in stdenvNoCC.mkDerivation ({
   '';
 
   passthru = {
-    updateScript = [ ./update-grafana-plugin.sh pname ];
+    updateScript = ./update-grafana-plugins.sh;
   } // passthru;
 
   meta = with lib; {
