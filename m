From: "positiveEV" <50848762+positiveEV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvswitch module: fixing missing ovschema path for db upgrade
Date: Sat, 25 Jan 2025 17:13:11 +0000
Message-ID: <376751.patch.8f02400c43f3@nixpkgs.nixlore.dev>
In-Reply-To: <376751@nixpkgs.nixlore.dev>
References: <376751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376751/commits/8f02400c43f34b6ffbb3e21591c65227069db277
X-GitHub-Login: positiveEV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/openvswitch.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/openvswitch.nix b/nixos/modules/virtualisation/openvswitch.nix
index 498044ce43c8..5a64c0746c21 100644
--- a/nixos/modules/virtualisation/openvswitch.nix
+++ b/nixos/modules/virtualisation/openvswitch.nix
@@ -85,10 +85,10 @@ in
               "${cfg.package}/share/openvswitch/vswitch.ovsschema"
           fi
           chmod -R +w /var/db/openvswitch
-          if ${cfg.package}/bin/ovsdb-tool needs-conversion /var/db/openvswitch/conf.db | grep -q "yes"
+          if ${cfg.package}/bin/ovsdb-tool needs-conversion /var/db/openvswitch/conf.db "${cfg.package}/share/openvswitch/vswitch.ovsschema" | grep -q "yes"
           then
             echo "Performing database upgrade"
-            ${cfg.package}/bin/ovsdb-tool convert /var/db/openvswitch/conf.db
+            ${cfg.package}/bin/ovsdb-tool convert /var/db/openvswitch/conf.db "${cfg.package}/share/openvswitch/vswitch.ovsschema"
           else
             echo "Database already up to date"
           fi
