From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/redmine: allow using sidekiq
Date: Sat, 24 May 2025 02:47:56 +0000
Message-ID: <410383.patch.bfb7d3db2e8d@nixpkgs.nixlore.dev>
In-Reply-To: <410383@nixpkgs.nixlore.dev>
References: <410383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410383/commits/bfb7d3db2e8d36ac2d5f7aaf130b2db2261363a1
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/redmine.nix | 29 +++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 913eb3e4daec..8baa594d50aa 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -308,6 +308,18 @@ in
           example = "/run/current-system/sw/share/X11/fonts/LiberationSans-Regular.ttf";
         };
       };
+
+      queueAdapter = {
+        type = mkOption {
+          type = types.enum [
+            "internal"
+            "sidekiq"
+          ];
+          example = "sidekiq";
+          default = "internal";
+          description = "Queue adapter to use.";
+        };
+      };
     };
   };
 
@@ -530,6 +542,23 @@ in
 
     };
 
+    systemd.services.redmine-sidekiq = {
+      after = [
+        "network.target"
+      ];
+      environment = null;
+      path = [ ];
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        TimeoutSec = "300";
+        Restart = "always";
+        WorkingDirectory = "${cfg.package}/share/redmine";
+        ExecStart = "{bundle} exec sidekiq --concurrency 1 --environment production --require ${cfg.package}/share/redmine";
+      };
+    };
+
     users.users = optionalAttrs (cfg.user == "redmine") {
       redmine = {
         group = cfg.group;
