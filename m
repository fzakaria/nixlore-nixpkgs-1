From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/fcgiwrap: use new assertions/warnings format
Date: Mon, 16 Sep 2024 18:52:26 +0000
Message-ID: <342372.patch.2529c3fd7901@nixpkgs.nixlore.dev>
In-Reply-To: <342372@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372/commits/2529c3fd7901dcf9de1ea35ae1b118a7b732d5a0
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-servers/fcgiwrap.nix | 46 +++++++++----------
 1 file changed, 22 insertions(+), 24 deletions(-)

diff --git a/nixos/modules/services/web-servers/fcgiwrap.nix b/nixos/modules/services/web-servers/fcgiwrap.nix
index 493cd710c1bb..eb04906c5d99 100644
--- a/nixos/modules/services/web-servers/fcgiwrap.nix
+++ b/nixos/modules/services/web-servers/fcgiwrap.nix
@@ -119,30 +119,28 @@ in
   };
 
   config = {
-    assertions = concatLists (
-      mapAttrsToList (name: cfg: [
-        {
-          assertion = cfg.socket.type == "unix" -> cfg.socket.user != null;
-          message = "Socket owner is required for the UNIX socket type.";
-        }
-        {
-          assertion = cfg.socket.type == "unix" -> cfg.socket.group != null;
-          message = "Socket owner is required for the UNIX socket type.";
-        }
-        {
-          assertion = cfg.socket.user != null -> cfg.socket.type == "unix";
-          message = "Socket owner can only be set for the UNIX socket type.";
-        }
-        {
-          assertion = cfg.socket.group != null -> cfg.socket.type == "unix";
-          message = "Socket owner can only be set for the UNIX socket type.";
-        }
-        {
-          assertion = cfg.socket.mode != null -> cfg.socket.type == "unix";
-          message = "Socket mode can only be set for the UNIX socket type.";
-        }
-      ]) config.services.fcgiwrap.instances
-    );
+    assertions.services.fcgiwrap.instances = mapAttrs (name: cfg: {
+      socketOwnerRequired = {
+        assertion = cfg.socket.type == "unix" -> cfg.socket.user != null;
+        message = "Socket owner is required for the UNIX socket type.";
+      };
+      socketGroupRequired = {
+        assertion = cfg.socket.type == "unix" -> cfg.socket.group != null;
+        message = "Socket group is required for the UNIX socket type.";
+      };
+      socketOwnerOnlyForUnix = {
+        assertion = cfg.socket.user != null -> cfg.socket.type == "unix";
+        message = "Socket owner can only be set for the UNIX socket type.";
+      };
+      socketGroupOnlyForUnix = {
+        assertion = cfg.socket.group != null -> cfg.socket.type == "unix";
+        message = "Socket group can only be set for the UNIX socket type.";
+      };
+      socketModeOnlyForUnix = {
+        assertion = cfg.socket.mode != null -> cfg.socket.type == "unix";
+        message = "Socket mode can only be set for the UNIX socket type.";
+      };
+    }) config.services.fcgiwrap.instances;
 
     systemd.services = forEachInstance (cfg: {
       after = [ "nss-user-lookup.target" ];
