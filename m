From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests/loki: temporarily patch broken upstream conf
Date: Sat, 30 Nov 2024 23:49:12 +0000
Message-ID: <360603.patch.f73d66273e66@nixpkgs.nixlore.dev>
In-Reply-To: <360603@nixpkgs.nixlore.dev>
References: <360603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360603/commits/f73d66273e668c55bf43e32bc05a8bcec7ec4476
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/loki.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/loki.nix b/nixos/tests/loki.nix
index 81103a5ee4ca..8f5e23c3ac08 100644
--- a/nixos/tests/loki.nix
+++ b/nixos/tests/loki.nix
@@ -13,7 +13,12 @@ import ./make-test-python.nix (
       {
         services.loki = {
           enable = true;
-          configFile = "${pkgs.grafana-loki.src}/cmd/loki/loki-local-config.yaml";
+
+          # FIXME(globin) revert to original file when upstream fix released
+          # configFile = "${pkgs.grafana-loki.src}/cmd/loki/loki-local-config.yaml";
+          configFile = pkgs.runCommandNoCC "patched-loki-cfg.yml" { } ''
+            sed '/metric_aggregation/!b;n;/enable/d' "${pkgs.grafana-loki.src}/cmd/loki/loki-local-config.yaml" > $out
+          '';
         };
         services.promtail = {
           enable = true;
