From: "Oskar Manhart" <52569953+oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] nixos/pelican-panel: clear stale caches on boot
Date: Fri, 11 Dec 2026 15:52:07 +0000
Message-ID: <600860.patch.624f03ecd48c@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/624f03ecd48ca59e12498ad16115b5028f62763b
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pelican-panel.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
index 9354befbb36e..a6ef8ea5c5a6 100644
--- a/nixos/modules/services/misc/pelican-panel.nix
+++ b/nixos/modules/services/misc/pelican-panel.nix
@@ -83,6 +83,7 @@ let
     # Rebuild the working webroot when the panel package changes
     if [ "$(cat $WWW/.nix-store-path 2>/dev/null || true)" != "$STORE" ]; then
       rm -rf "$WWW"
+      rm -rf "$STATE"/bootstrap-cache/*
       cp -r "$STORE" "$WWW"
       chmod -R u+w "$WWW"
       echo "$STORE" > "$WWW/.nix-store-path"
@@ -252,16 +253,16 @@ in
       }
     ];
 
-    users.users = optionalAttrs (cfg.user == "pelican") {
-      pelican = {
-        isSystemUser = true;
-        inherit (cfg) group;
-        home = cfg.stateDir;
+    users = {
+      users = optionalAttrs (cfg.user == "pelican") {
+        pelican = {
+          isSystemUser = true;
+          inherit (cfg) group;
+          home = cfg.stateDir;
+        };
       };
-    };
 
-    users.groups = optionalAttrs (cfg.group == "pelican") {
-      pelican = { };
+      groups = optionalAttrs (cfg.group == "pelican") { pelican = { }; };
     };
 
     services = {
@@ -395,6 +396,7 @@ in
           pelican-scheduler = {
             description = "Pelican Panel Scheduler";
             after = [ "pelican-setup.service" ];
+            requires = [ "pelican-setup.service" ];
 
             serviceConfig = {
               Type = "oneshot";
