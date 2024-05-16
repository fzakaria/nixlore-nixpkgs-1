From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/loki: use `cfg.package`
Date: Thu, 16 May 2024 20:11:52 +0000
Message-ID: <312294.patch.ae48735c531a@nixpkgs.nixlore.dev>
In-Reply-To: <312294@nixpkgs.nixlore.dev>
References: <312294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312294/commits/ae48735c531aaa01fb083333b1ec7e538c04b99d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/loki.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/loki.nix b/nixos/modules/services/monitoring/loki.nix
index a53830fd64c8..9af1de6aa11f 100644
--- a/nixos/modules/services/monitoring/loki.nix
+++ b/nixos/modules/services/monitoring/loki.nix
@@ -101,7 +101,7 @@ in {
                else cfg.configFile;
         validateConfig = file:
         pkgs.runCommand "validate-loki-conf" {
-          nativeBuildInputs = [ pkgs.grafana-loki ];
+          nativeBuildInputs = [ cfg.package ];
         } ''
             loki -verify-config -config.file "${file}"
             ln -s "${file}" "$out"
