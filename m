From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grafana-loki,promtail: 3.4.3 -> 3.5.0
Date: Wed, 23 Apr 2025 03:42:39 +0000
Message-ID: <401011.patch.ec55356bd721@nixpkgs.nixlore.dev>
In-Reply-To: <401011@nixpkgs.nixlore.dev>
References: <401011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401011/commits/ec55356bd72199954f257e65a550329b8588b063
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/loki/releases/tag/v3.5.0

diff: https://github.com/grafana/loki/compare/v3.4.3...v3.5.0

Co-authored-by: emilylange <git@emilylange.de>
---
 nixos/tests/loki.nix                     | 9 ++++++---
 pkgs/by-name/gr/grafana-loki/package.nix | 4 ++--
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/loki.nix b/nixos/tests/loki.nix
index 9c08c4312c97..08cccbb43c0d 100644
--- a/nixos/tests/loki.nix
+++ b/nixos/tests/loki.nix
@@ -13,10 +13,13 @@
       services.loki = {
         enable = true;
 
-        # FIXME(globin) revert to original file when upstream fix released
+        # FIXME: revert to original file when upstream fix released
+        #  https://github.com/grafana/loki/issues/16990
+        #  https://github.com/grafana/loki/issues/17736
         # configFile = "${pkgs.grafana-loki.src}/cmd/loki/loki-local-config.yaml";
-        configFile = pkgs.runCommandNoCC "patched-loki-cfg.yml" { } ''
-          sed '/metric_aggregation/!b;n;/enable/d' "${pkgs.grafana-loki.src}/cmd/loki/loki-local-config.yaml" > $out
+        configFile = pkgs.runCommand "patched-loki-cfg.yml" { } ''
+          substitute "${pkgs.grafana-loki.src}/cmd/loki/loki-local-config.yaml" "$out" \
+            --replace-fail "enable_multi_variant_queries: true" ""
         '';
       };
       services.promtail = {
diff --git a/pkgs/by-name/gr/grafana-loki/package.nix b/pkgs/by-name/gr/grafana-loki/package.nix
index 2e854d8e18b2..dec858ab3028 100644
--- a/pkgs/by-name/gr/grafana-loki/package.nix
+++ b/pkgs/by-name/gr/grafana-loki/package.nix
@@ -12,14 +12,14 @@
 }:
 
 buildGoModule rec {
-  version = "3.4.3";
+  version = "3.5.0";
   pname = "grafana-loki";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "loki";
     rev = "v${version}";
-    hash = "sha256-1tI9X2eIKuWEWJBbN4UAw8yeRrjgfqcenJyTNMk5rqU=";
+    hash = "sha256-XQCEdx6jgV4i6CNQVcu4wrABgiZD7WpS0nM+oF6db9k=";
   };
 
   vendorHash = null;
