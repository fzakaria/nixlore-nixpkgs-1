From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gdm: Fix fingerprint auth rules
Date: Wed, 03 Jul 2024 14:54:39 +0000
Message-ID: <324347.rc1664337154@nixpkgs.nixlore.dev>
In-Reply-To: <324347.patch.af0cdb44a001@nixpkgs.nixlore.dev>
References: <324347@nixpkgs.nixlore.dev> <324347.patch.af0cdb44a001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324347#discussion_r1664337154
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -321,21 +322,31 @@ in
> [...]
> -        auth       optional                    pam_permit.so
>          auth       required                    pam_env.so
>          auth       [success=ok default=1]      ${pkgs.gnome.gdm}/lib/security/pam_gdm.so
> +        ${lib.optionalString
> +          pamCfg.gdm-fingerprint.enableGnomeKeyring
> +          "auth       optional                    ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so"}
> +        # So that pam_gdm has something to skip over in the default branch when gnome-keyring is disabled.
> +        auth       optional                    pam_permit.so

```suggestion
        ${if pamCfg.gdm-fingerprint.enableGnomeKeyring then
          "auth       optional                    ${pkgs.gnome-keyring}/lib/security/pam_gnome_keyring.so" else
          # So that pam_gdm has something to skip over in the default branch when gnome-keyring is disabled.
          "auth       optional                    pam_permit.so"}
```
So that the `pam_permit.so` line is only included when it needs to be.
