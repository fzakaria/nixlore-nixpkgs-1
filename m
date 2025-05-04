From: "plustik" <plustik@tecks.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix(regreet): missing username attribute
Date: Sun, 04 May 2025 13:11:27 +0000
Message-ID: <404116.patch.5253b1484f7c@nixpkgs.nixlore.dev>
In-Reply-To: <404116@nixpkgs.nixlore.dev>
References: <404116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404116/commits/5253b1484f7cec01ce03f30f900281555d46c8ab
X-GitHub-Login: plustik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/regreet.nix | 36 +++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
index d865b1008b45..a397308af89b 100644
--- a/nixos/modules/programs/regreet.nix
+++ b/nixos/modules/programs/regreet.nix
@@ -155,27 +155,47 @@ in
 
     environment.etc = {
       "greetd/regreet.css" =
-        if lib.isPath cfg.extraCss then { source = cfg.extraCss; } else { text = cfg.extraCss; };
+        if lib.isPath cfg.extraCss then
+          {
+            source = cfg.extraCss;
+          }
+        else
+          {
+            text = cfg.extraCss;
+          };
 
       "greetd/regreet.toml".source = settingsFormat.generate "regreet.toml" cfg.settings;
     };
 
     systemd.tmpfiles.settings."10-regreet" =
       let
+        defaultSessionUserName = config.services.greetd.settings.default_session.user;
+        isDefaultSessionUser =
+          key:
+          defaultSessionUserName == key
+          || defaultSessionUserName == (builtins.getAttr key config.users.users).name;
+        userAttrNameToGroup =
+          key: if isDefaultSessionUser key then (builtins.getAttr key config.users.users).group else null;
+        defaultSessionUserGroup = builtins.head (
+          builtins.filter (x: x != null) (
+            builtins.map userAttrNameToGroup (builtins.attrNames config.users.users)
+          )
+        );
         defaultConfig = {
           user = "greeter";
-          group = config.users.users.${config.services.greetd.settings.default_session.user}.group;
+          group = defaultSessionUserGroup;
           mode = "0755";
         };
         dataDir =
           if lib.versionAtLeast (cfg.package.version) "0.2.0" then
-            { "/var/lib/regreet".d = defaultConfig; }
+            {
+              "/var/lib/regreet".d = defaultConfig;
+            }
           else
-            { "/var/cache/regreet".d = defaultConfig; };
+            {
+              "/var/cache/regreet".d = defaultConfig;
+            };
       in
-      {
-        "/var/log/regreet".d = defaultConfig;
-      }
-      // dataDir;
+      { "/var/log/regreet".d = defaultConfig; } // dataDir;
   };
 }
