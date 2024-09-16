From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flarum: fix installation and migration logic
Date: Mon, 16 Sep 2024 07:00:14 +0000
Message-ID: <342226.patch.6b25604415b5@nixpkgs.nixlore.dev>
In-Reply-To: <342226@nixpkgs.nixlore.dev>
References: <342226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342226/commits/6b25604415b5ff831d405105a3c5f8c4384f0a1f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 317a52a7570617ec89d733f8e4dd5865fb653f8a)
---
 nixos/modules/services/web-apps/flarum.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
index 95ebcc23e7e8..129f5a282681 100644
--- a/nixos/modules/services/web-apps/flarum.nix
+++ b/nixos/modules/services/web-apps/flarum.nix
@@ -203,10 +203,13 @@ in {
         ln -sf ${cfg.package}/share/php/flarum/public/index.php public/
       '' + optionalString (cfg.createDatabaseLocally && cfg.database.driver == "mysql") ''
         if [ ! -f config.php ]; then
-            php flarum install --file=${flarumInstallConfig}
+          php flarum install --file=${flarumInstallConfig}
+        fi
+      '' + ''
+        if [ -f config.php ]; then
+          php flarum migrate
+          php flarum cache:clear
         fi
-        php flarum migrate
-        php flarum cache:clear
       '';
     };
   };
