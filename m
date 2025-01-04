From: "Illia Pshonkin" <sudokamikaze@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/victoriametrics: Add assertions & changelog
Date: Sat, 04 Jan 2025 22:44:09 +0000
Message-ID: <370996.patch.67875059580c@nixpkgs.nixlore.dev>
In-Reply-To: <370996@nixpkgs.nixlore.dev>
References: <370996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370996/commits/67875059580c0922257c818af2392db3c67b6282
X-GitHub-Login: Sudokamikaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2505.section.md    |  2 ++
 nixos/modules/services/databases/victoriametrics.nix | 10 ++++++++++
 2 files changed, 12 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 44e8e6b84364..3ff76702a47b 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -450,6 +450,8 @@ Alongside many enhancements to NixOS modules and general system improvements, th
 
 - [`hardware.xone`](#opt-hardware.xone.enable) will also enable [`hardware.xpad-noone`](#opt-hardware.xpad-noone.enable) to provide Xbox 360 driver by default.
 
+- `service.victoriametrics` now has optional parameters `basicAuthUser` `basicAuthPasswordFile` to enable basic auth functionality of `victoriametrics` package.  Those options can be used for authentication on `victoriametrics` level as a replacement of `vmauth` used for single-instances as auth frontend
+
 - `services.mysql` now supports easy cluster setup via [`services.mysql.galeraCluster`](#opt-services.mysql.galeraCluster.enable) option.
 
   Example:
diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
index e9e0a70422b7..f1bba02ad7ba 100644
--- a/nixos/modules/services/databases/victoriametrics.nix
+++ b/nixos/modules/services/databases/victoriametrics.nix
@@ -144,6 +144,16 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+
+    assertions = [
+      {
+        assertion =
+          (cfg.basicAuthUsername != null && cfg.basicAuthPasswordFile == null)
+          || (cfg.basicAuthUsername == null && cfg.basicAuthPasswordFile != null);
+        message = "Both basicAuthUsername and basicAuthPasswordFile must be set together to enable basicAuth functionality, or neither should be set.";
+      }
+    ];
+
     systemd.services.victoriametrics = {
       description = "VictoriaMetrics time series database";
       wantedBy = [ "multi-user.target" ];
