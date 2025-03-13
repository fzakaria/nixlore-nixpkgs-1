From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/flarum: restart on package update
Date: Thu, 13 Mar 2025 08:18:05 +0000
Message-ID: <389453.patch.8125e281fd09@nixpkgs.nixlore.dev>
In-Reply-To: <389453@nixpkgs.nixlore.dev>
References: <389453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389453/commits/8125e281fd095e1d3c7448683ad2de6fc5c1dbd6
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensures the Flarum service automatically restarts when its package is updated, preventing stale instances from running after upgrades.
---
 nixos/modules/services/web-apps/flarum.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
index c60416970a27..ace42173cb56 100644
--- a/nixos/modules/services/web-apps/flarum.nix
+++ b/nixos/modules/services/web-apps/flarum.nix
@@ -196,6 +196,10 @@ in
       }
     ];
 
+    systemd.services."phpfpm-flarum" = {
+      restartTriggers = [ cfg.package ];
+    };
+
     systemd.services.flarum-install = {
       description = "Flarum installation";
       requiredBy = [ "phpfpm-flarum.service" ];
