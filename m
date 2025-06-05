From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: change `cfg.database.createDatabase` default from `true` to `false`
Date: Thu, 05 Jun 2025 20:29:22 +0000
Message-ID: <413498.c2946098526@nixpkgs.nixlore.dev>
In-Reply-To: <413498@nixpkgs.nixlore.dev>
References: <413498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413498#issuecomment-2946098526
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: Whoops, you meant `createDatabase` and `host`, not the implications to `socket` and `host` because of this. One moment please, I will have to update this comment.

---

Edit2: Something along the lines of
```diff
diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index 7da42084550d..f3a29eb20839 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -500,6 +500,15 @@ in
       }
     ];
 
+    warnings =
+      lib.optional
+        (cfg.database.createDatabase -> opt.database.host.highestPrio < (lib.mkOptionDefault { }).priority)
+        ''
+          ${opt.database.host} is set and ${opt.database.createDatabase} enabled, which uses ${opt.database.socket}.
+          This is either unneccesary or a configuration error.
+          Either disable ${opt.database.createDatabase} and manage and setup the database yourself, or simply unset ${opt.database.host}.
+        '';
+
     services.forgejo.settings = {
       DEFAULT = {
         RUN_MODE = mkDefault "prod";
```
would produce the following warning:
```
trace: evaluation warning: services.forgejo.database.host is set and services.forgejo.database.createDatabase enabled, which uses services.forgejo.database.socket.
This is either unneccesary or a configuration error.
Either disable services.forgejo.database.createDatabase and manage and setup the database yourself, or simply unset services.forgejo.database.host.
```
---

Initial comment:

One possible implementation of such warning would look like:
```diff
diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index 7da42084550d..4a32a6b9b67e 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -514,7 +514,11 @@ in
         (mkIf (useMysql || usePostgresql) {
           HOST =
             if cfg.database.socket != null then
-              cfg.database.socket
+              lib.warnIf (opt.database.host.highestPrio < (lib.mkOptionDefault { }).priority) ''
+                ${opt.database.socket} (${cfg.database.socket}) and ${opt.database.host} (${cfg.database.host}) are both set,
+                but ${opt.database.socket} takes priority over ${opt.database.host}.
+                You can safely remove ${opt.database.host}.
+              '' cfg.database.socket
             else
               cfg.database.host + ":" + toString cfg.database.port;
           NAME = cfg.database.name;
```
At which point we should also finally update `services.forgejo.database.socket`'s `defaultText` to match the `default`, as `defaultText` is what the manual (and option search) renders:
```diff
diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index 4a32a6b9b67e..dcaa5565804f 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -222,7 +222,14 @@ in
               "/run/mysqld/mysqld.sock"
             else
               null;
-          defaultText = literalExpression "null";
+          defaultText = literalExpression ''
+            if (config.${opt.database.createDatabase} && config.${opt.database.type} == "postgres") then
+              "/run/postgresql"
+            else if (config.${opt.database.createDatabase} && config.${opt.database.type} == "mysql") then
+              "/run/mysqld/mysqld.sock"
+            else
+              null;
+          '';
           example = "/run/mysqld/mysqld.sock";
           description = "Path to the unix socket file to use for authentication.";
         };
```
An example of such warning produced by this would look like:
```
trace: evaluation warning: services.forgejo.database.socket (/run/postgresql) and services.forgejo.database.host (127.0.0.2) are both set,
but services.forgejo.database.socket takes priority over services.forgejo.database.host.
You can safely remove services.forgejo.database.host.
```
