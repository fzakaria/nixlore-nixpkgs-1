From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Thu, 03 Apr 2025 19:01:46 +0000
Message-ID: <388463.rc2027581189@nixpkgs.nixlore.dev>
In-Reply-To: <388463.rc2023791207@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.rc2023791207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2027581189
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -672,11 +716,15 @@ in
> [...]
> +        ${if (cfg.mailUser != null) then cfg.mailUser else cfg.settings.mail_uid} =
> +          {
> +            description = "Virtual Mail User";
> +            isSystemUser = true;
> +          }
> +          // optionalAttrs (cfg.mailGroup != null || cfg.settings.mail_gid != null) {
> +            group = if (cfg.mailGroup != null) then cfg.mailGroup else cfg.settings.gid;
> +          };

just noticed this: `cfg.createMailUser` affects the creation of `mailUser` & `mailGroup`, while its description states that it affects `cfg.user` & `cfg.group`. I assume the current implementation in `master` is correct and the description should be updated?

Regarding your comment: I agree that it looks messy and could maybe be implemented better, but in all other places `cfg.settings` takes precedence over the 'legacy' options (as we use `mkDefault` for setting, well, defaults, in `config.services.dovecot2.settings = {}`). Wouldn't it be better to follow that logic here too?

The following is a little clearer, it tries `settings.mail_{uid,gid}` before 'falling back' to `mail{User,Group}` (if set):

```diff
@@ -716,16 +725,26 @@ in
           group = cfg.group;
         };
       }
-      // optionalAttrs (cfg.createMailUser && (cfg.mailUser != null || cfg.settings.mail_uid != null)) {
-        ${if (cfg.mailUser != null) then cfg.mailUser else cfg.settings.mail_uid} =
+      // (
+        if (cfg.settings.mail_uid != null) then
           {
-            description = "Virtual Mail User";
-            isSystemUser = true;
+            ${cfg.settings.mail_uid} = {
+              description = "Virtual Mail User";
+              isSystemUser = true;
+            } // optionalAttrs (cfg.settings.mail_gid != null) { group = cfg.settings.gid; };
           }
-          // optionalAttrs (cfg.mailGroup != null || cfg.settings.mail_gid != null) {
-            group = if (cfg.mailGroup != null) then cfg.mailGroup else cfg.settings.gid;
-          };
-      };
+        else
+          (optionalAttrs (cfg.createMailUser && cfg.mailUser != null) {
+            ${cfg.mailUser} =
+              {
+                description = "Virtual Mail User";
+                isSystemUser = true;
+              }
+              // optionalAttrs (cfg.mailGroup != null) {
+                group = cfg.mailGroup;
+              };
+          })
+      );

     users.groups =
       {
@@ -734,9 +753,14 @@ in
       // optionalAttrs (cfg.group == "dovecot2") {
         dovecot2.gid = config.ids.gids.dovecot2;
       }
-      // optionalAttrs (cfg.createMailUser && (cfg.mailGroup != null || cfg.settings.mail_gid != null)) {
-        ${if (cfg.mailGroup != null) then cfg.mailGroup else cfg.settings.mail_gid} = { };
-      };
+      // (
+        if (cfg.settings.mail_gid != null) then
+          { ${cfg.settings.mail_gid} = { }; }
+        else
+          (optionalAttrs (cfg.createMailUser && cfg.mailGroup != null) {
+            ${cfg.mailGroup} = { };
+          })
+      );

     environment.etc."dovecot/dovecot.conf".source = cfg.configFile;
```
