From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/flarum: restart on package update
Date: Sun, 16 Mar 2025 06:29:25 +0000
Message-ID: <390307.patch.f3e78005058b@nixpkgs.nixlore.dev>
In-Reply-To: <390307@nixpkgs.nixlore.dev>
References: <390307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390307/commits/f3e78005058bd5d1af420be7d26c43014d98b5fd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensures the Flarum service automatically restarts when its package is updated, preventing stale instances from running after upgrades.

(cherry picked from commit 8125e281fd095e1d3c7448683ad2de6fc5c1dbd6)
---
 nixos/modules/services/web-apps/flarum.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
index c466d2700b1c..909d0c810aeb 100644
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
