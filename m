From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: ensure global section is always first
Date: Thu, 12 Sep 2024 08:24:59 +0000
Message-ID: <341257.rc1756383325@nixpkgs.nixlore.dev>
In-Reply-To: <341257.patch.1f06af995264@nixpkgs.nixlore.dev>
References: <341257@nixpkgs.nixlore.dev> <341257.patch.1f06af995264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341257#discussion_r1756383325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -6,7 +6,13 @@ let
> [...]
>  
>    settingsFormat = pkgs.formats.ini { };
> -  configFile = settingsFormat.generate "smb.conf" cfg.settings;
> +  # Ensure the global section is alaways first
> +  globalSettings = { global = cfg.settings.global; };
> +  sharesSettings = builtins.removeAttrs cfg.settings [ "global" ];
> +  globalConfigFile= settingsFormat.generate "smb-global.conf" globalSettings;
> +  sharesConfigFile = settingsFormat.generate "smb-shares.conf" sharesSettings;

```suggestion
  globalConfigFile = settingsFormat.generate "smb-global.conf" { global = cfg.settings.global; };
  sharesConfigFile = settingsFormat.generate "smb-shares.conf" (lib.removeAttrs cfg.settings [ "global" ]);
```
