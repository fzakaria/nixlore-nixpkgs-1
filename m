From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 58/64] nixos/pixelfed: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:15 +0000
Message-ID: <343796.patch.c2061c1984bd@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/c2061c1984bdbe2e3e5b23eacb3bdc9a27f4317f
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/pixelfed.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index 46d671f8504b..edd85464c8d3 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -435,11 +435,17 @@ in {
       '';
     };
 
-    systemd.tmpfiles.rules = [
+    systemd.tmpfiles.settings."10-pixelfed" = {
       # Cache must live across multiple systemd units runtimes.
-      "d ${cfg.runtimeDir}/                         0700 ${user} ${group} - -"
-      "d ${cfg.runtimeDir}/cache                    0700 ${user} ${group} - -"
-    ];
+      ${cfg.runtimeDir}.d = {
+        inherit user group;
+        mode = "0700";
+      };
+      "${cfg.runtimeDir}/cache".d = {
+        inherit user group;
+        mode = "0700";
+      };
+    };
 
     # Enable NGINX to access our phpfpm-socket.
     users.users."${config.services.nginx.user}".extraGroups = [ cfg.group ];
