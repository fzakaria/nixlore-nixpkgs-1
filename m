From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/samba: ensure global section is always first
Date: Thu, 12 Sep 2024 13:03:20 +0000
Message-ID: <341257.rc1756820657@nixpkgs.nixlore.dev>
In-Reply-To: <341257.patch.1f06af995264@nixpkgs.nixlore.dev>
References: <341257@nixpkgs.nixlore.dev> <341257.patch.1f06af995264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341257#discussion_r1756820657
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
> @@ -6,7 +6,11 @@ let
>    cfg = config.services.samba;
>  
>    settingsFormat = pkgs.formats.ini { };
> -  configFile = settingsFormat.generate "smb.conf" cfg.settings;
> +  # Ensure the global section is alaways first

```suggestion
  # Ensure the global section is always first
```
