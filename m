From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: enable pam_systemd_loadkey if available
Date: Tue, 30 Jul 2024 08:24:20 +0000
Message-ID: <286587.rc1696543774@nixpkgs.nixlore.dev>
In-Reply-To: <286587.rc1695022768@nixpkgs.nixlore.dev>
References: <286587@nixpkgs.nixlore.dev> <286587.rc1695022768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286587#discussion_r1696543774
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -311,6 +311,9 @@ in
>        gdm-autologin.text = ''
>          auth      requisite     pam_nologin.so
>          auth      required      pam_succeed_if.so uid >= 1000 quiet
> +        ${lib.optionalString (config.boot.initrd.systemd.enable && versionAtLeast (getVersion config.systemd.package) "255") ''
> +          auth       optional ${config.systemd.package}/lib/security/pam_systemd_loadkey.so

So something like 

```patch
diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index 66f6468811a6..7f62b1d91b71 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -311,12 +311,12 @@ in
       gdm-autologin.text = ''
         auth      requisite     pam_nologin.so
         auth      required      pam_succeed_if.so uid >= 1000 quiet
-        ${lib.optionalString (config.boot.initrd.systemd.enable && versionAtLeast (getVersion config.systemd.package) "255") ''
-          auth       optional ${config.systemd.package}/lib/security/pam_systemd_loadkey.so
-        ''}
-        ${lib.optionalString pamCfg.login.enableGnomeKeyring ''
-          auth       [success=ok default=1]      ${pkgs.gnome.gdm}/lib/security/pam_gdm.so
+        
+        ${if pamCfg.login.enableGnomeKeyring then ''
+          auth       [success=ok default=1]      ${config.systemd.package}/lib/security/pam_systemd_loadkey.so
           auth       optional                    ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so
+        '' else ''
+          auth       optional                    ${config.systemd.package}/lib/security/pam_systemd_loadkey.so
         ''}
         auth      required      pam_permit.so
 
```

should work?

EDIT: but I think we should still check if systemd is available in initrd.
