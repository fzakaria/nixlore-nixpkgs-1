From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/64] nixos/confluence: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:52 +0000
Message-ID: <343796.patch.33db31a0105d@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/33db31a0105de228d37a816467056ea5ace6f60c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/atlassian/confluence.nix         | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/web-apps/atlassian/confluence.nix b/nixos/modules/services/web-apps/atlassian/confluence.nix
index 683a1c7603ef..1a277cd548e0 100644
--- a/nixos/modules/services/web-apps/atlassian/confluence.nix
+++ b/nixos/modules/services/web-apps/atlassian/confluence.nix
@@ -163,16 +163,16 @@ in
 
     users.groups.${cfg.group} = {};
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.home}' - ${cfg.user} - - -"
-      "d /run/confluence - - - - -"
-
-      "L+ /run/confluence/home - - - - ${cfg.home}"
-      "L+ /run/confluence/logs - - - - ${cfg.home}/logs"
-      "L+ /run/confluence/temp - - - - ${cfg.home}/temp"
-      "L+ /run/confluence/work - - - - ${cfg.home}/work"
-      "L+ /run/confluence/server.xml - - - - ${cfg.home}/server.xml"
-    ];
+    systemd.tmpfiles.settings."10-confluence" = {
+      ${cfg.home}.d.user = cfg.user;
+      "/run/confluence".d = { };
+
+      "/run/confluence/home"."L+".argument = cfg.home;
+      "/run/confluence/logs"."L+".argument = "${cfg.home}/logs";
+      "/run/confluence/temp"."L+".argument = "${cfg.home}/temp";
+      "/run/confluence/work"."L+".argument = "${cfg.home}/work";
+      "/run/confluence/server.xml"."L+".argument = "${cfg.home}/server.xml";
+    };
 
     systemd.services.confluence = {
       description = "Atlassian Confluence";
