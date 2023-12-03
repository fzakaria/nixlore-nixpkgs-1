From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] nixos/tsm-client: stricter assertions
Date: Sun, 03 Dec 2023 15:31:26 +0000
Message-ID: <271886.patch.98c03bf8c6b1@nixpkgs.nixlore.dev>
In-Reply-To: <271886@nixpkgs.nixlore.dev>
References: <271886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271886/commits/98c03bf8c6b173a9eb4eb0296a9abadcb9a65873
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check for spaces or duplicate names in server config keys.
Since server config keys are case insensitive,
a setting like

```
{
  compression = "yes";
  Compression = "no";
}
```

would lead to an ambiguous configuration.
---
 nixos/modules/programs/tsm-client.nix | 53 +++++++++++++++++----------
 1 file changed, 34 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/programs/tsm-client.nix b/nixos/modules/programs/tsm-client.nix
index 093f0b52c519..03dc50eea801 100644
--- a/nixos/modules/programs/tsm-client.nix
+++ b/nixos/modules/programs/tsm-client.nix
@@ -2,11 +2,11 @@
 
 let
 
-  inherit (lib.attrsets) attrValues mapAttrsToList removeAttrs;
-  inherit (lib.lists) allUnique concatLists elem isList map;
+  inherit (lib.attrsets) attrNames attrValues mapAttrsToList removeAttrs;
+  inherit (lib.lists) all allUnique concatLists elem isList map;
   inherit (lib.modules) mkDefault mkIf;
   inherit (lib.options) mkEnableOption mkOption mkPackageOption;
-  inherit (lib.strings) concatLines optionalString toLower;
+  inherit (lib.strings) concatLines match optionalString toLower;
   inherit (lib.trivial) isInt;
   inherit (lib.types) addCheck attrsOf coercedTo either enum int lines listOf nonEmptyStr nullOr oneOf path port singleLineStr strMatching submodule;
 
@@ -175,26 +175,41 @@ let
   servernames = map (s: s.servername) (attrValues cfg.servers);
 
   assertions =
-  [
-    {
-      assertion = allUnique (map toLower servernames);
+    [
+      {
+        assertion = allUnique (map toLower servernames);
+        message = ''
+          TSM server names
+          (option `programs.tsmClient.servers`)
+          contain duplicate name
+          (note that server names are case insensitive).
+        '';
+      }
+      {
+        assertion = (cfg.defaultServername!=null)->(elem cfg.defaultServername servernames);
+        message = ''
+          TSM default server name
+          `programs.tsmClient.defaultServername="${cfg.defaultServername}"`
+          not found in server names in
+          `programs.tsmClient.servers`.
+        '';
+      }
+    ] ++ (mapAttrsToList (name: serverCfg: {
+      assertion = all (key: null != match "[^[:space:]]+" key) (attrNames serverCfg);
       message = ''
-        TSM server names
-        (option `programs.tsmClient.servers`)
-        contain duplicate name
-        (note that server names are case insensitive).
+        TSM server setting names in
+        `programs.tsmClient.servers.${name}.*`
+        contain spaces, but that's not allowed.
       '';
-    }
-    {
-      assertion = (cfg.defaultServername!=null)->(elem cfg.defaultServername servernames);
+    }) cfg.servers) ++ (mapAttrsToList (name: serverCfg: {
+      assertion = allUnique (map toLower (attrNames serverCfg));
       message = ''
-        TSM default server name
-        `programs.tsmClient.defaultServername="${cfg.defaultServername}"`
-        not found in server names in
-        `programs.tsmClient.servers`.
+        TSM server setting names in
+        `programs.tsmClient.servers.${name}.*`
+        contain duplicate names
+        (note that setting names are case insensitive).
       '';
-    }
-  ];
+    }) cfg.servers);
 
   makeDsmSysLines = key: value:
     # Turn a key-value pair from the server options attrset
