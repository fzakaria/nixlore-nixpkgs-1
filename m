From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add back platforms argument
Date: Mon, 04 Dec 2023 13:17:54 +0000
Message-ID: <272033.patch.7f0f47a2feb8@nixpkgs.nixlore.dev>
In-Reply-To: <272033@nixpkgs.nixlore.dev>
References: <272033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272033/commits/7f0f47a2feb80b24293fbf2de17dd5b252b8dc8d
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix
index e81b4b4c0b1b..46461a0e4b7a 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix
@@ -35,8 +35,9 @@ let plat = stdenvNoCC.hostPlatform.system; in stdenvNoCC.mkDerivation ({
     updateScript = [ ./update-grafana-plugin.sh pname ];
   } // passthru;
 
-  meta = {
+  meta = with lib; {
     homepage = "https://grafana.com/grafana/plugins/${pname}";
-    license = lib.licenses.asl20;
+    license = licenses.asl20;
+    platforms = if isAttrs zipHash then attrNames zipHash else platforms.unix;
   } // meta;
 } // (builtins.removeAttrs args [ "zipHash" "pname" "version" "sha256" "meta" ]))
