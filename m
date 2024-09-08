From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/samba: migrate to structural settings (RFC42)
Date: Sun, 08 Sep 2024 11:08:54 +0000
Message-ID: <302681.rc1749189568@nixpkgs.nixlore.dev>
In-Reply-To: <302681.rc1749007905@nixpkgs.nixlore.dev>
References: <302681@nixpkgs.nixlore.dev> <302681.rc1749007905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302681#discussion_r1749189568
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -3,35 +3,12 @@
> [...]
>  
> -  configFile = pkgs.writeText "smb.conf"
> -    (if cfg.configText != null then cfg.configText else
> -    ''
> -      [global]
> -      security = ${cfg.securityType}
> -      passwd program = /run/wrappers/bin/passwd %u
> -      invalid users = ${smbToString cfg.invalidUsers}

@yshui Thank you for your feedback! :)
Yes you're right, I shouldn't break the default values like I did here.

What do you think if I put them back in the submodule options like this?

```nix
       settings = lib.mkOption {
-        type = lib.types.submodule { freeformType = settingsFormat.type; };
-        default = {};
+        type = lib.types.submodule {
+          freeformType = settingsFormat.type;
+          options = {
+            "global"."security" = lib.mkOption {
+              type = lib.types.enum [ "auto" "user" "domain" "ads" ];
+              default = "user";
+              description = "Samba security type.";
+            };
+            "global"."invalid users" = lib.mkOption {
+              type = lib.types.str;
+              default = "root";
+              description = "List of users who are denied to login via Samba.";
+            };
+            "global"."passwd program" = lib.mkOption {
+              type = lib.types.str;
+              default = "/run/wrappers/bin/passwd %u";
+              description = "Path to the passwd program.";
+            };
+          };
+        };
+        default = {
+          "global" = {
+            "security" = "user";
+            "passwd program" = "/run/wrappers/bin/passwd %u";
+            "invalid users" = "root";
+          };
+        };
         example = {
           "global" = {
             "security" = "user";
```
