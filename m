From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/64] nixos/nullmailer: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:05 +0000
Message-ID: <343796.patch.b0ff8f8fa520@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/b0ff8f8fa52000d6ef243c9ec48c4498ba04f283
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/nullmailer.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/mail/nullmailer.nix b/nixos/modules/services/mail/nullmailer.nix
index eb982ad00bd7..1f8dcd9b7107 100644
--- a/nixos/modules/services/mail/nullmailer.nix
+++ b/nixos/modules/services/mail/nullmailer.nix
@@ -207,12 +207,17 @@
       groups.${cfg.group} = { };
     };
 
-    systemd.tmpfiles.rules = [
-      "d /var/spool/nullmailer - ${cfg.user} ${cfg.group} - -"
-      "d /var/spool/nullmailer/failed 770 ${cfg.user} ${cfg.group} - -"
-      "d /var/spool/nullmailer/queue 770 ${cfg.user} ${cfg.group} - -"
-      "d /var/spool/nullmailer/tmp 770 ${cfg.user} ${cfg.group} - -"
-    ];
+    systemd.tmpfiles.settings."10-nullmailer" = let
+      defaultConfig = {
+        inherit (cfg) user group;
+        mode = "0770";
+      };
+    in {
+      "/var/spool/nullmailer".d = defaultConfig;
+      "/var/spool/nullmailer/failed".d = defaultConfig;
+      "/var/spool/nullmailer/queue".d = defaultConfig;
+      "/var/spool/nullmailer/tmp".d = defaultConfig;
+    };
 
     systemd.services.nullmailer = {
       description = "nullmailer";
