From: "Thomas" <thomas@mcth.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Reference user name from config
Date: Mon, 29 Apr 2024 18:45:21 +0000
Message-ID: <307808.patch.491b6ba7e576@nixpkgs.nixlore.dev>
In-Reply-To: <307808@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808/commits/491b6ba7e576720debba6824792577140b39bb14
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/quickwit.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/search/quickwit.nix b/nixos/modules/services/search/quickwit.nix
index 25ac8dd81e98..b380b626e381 100644
--- a/nixos/modules/services/search/quickwit.nix
+++ b/nixos/modules/services/search/quickwit.nix
@@ -64,7 +64,7 @@ in
     users.groups.quickwit = {};
     system.activationScripts.makeQuickwitDir = ''
       mkdir -p ${cfg.settings.data_dir}
-      chown -R quickwit:quickwit ${cfg.settings.data_dir}
+      chown -R ${config.users.users.quickwit.name}:${config.users.users.quickwit.group} ${cfg.settings.data_dir}
     '';
     systemd.services.quickwit = {
       description = "Quickwit search engine";
@@ -75,8 +75,8 @@ in
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/quickwit run --config ${configFile}";
         StateDirectory = cfg.settings.data_dir;
-        User = "quickwit";
-        Group = "quickwit";
+        User = "${config.users.users.quickwit.name}";
+        Group = "${config.users.users.quickwit.group}";
         ProtectHome = true;
         NoNewPrivileges = true;
         EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
