From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: Added flake option
Date: Tue, 03 Jun 2025 08:33:08 +0000
Message-ID: <413463.rc2123130164@nixpkgs.nixlore.dev>
In-Reply-To: <413463.patch.b5b04bb14655@nixpkgs.nixlore.dev>
References: <413463@nixpkgs.nixlore.dev> <413463.patch.b5b04bb14655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413463#discussion_r2123130164
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -1044,7 +1067,12 @@ in
> [...]
>              nameValuePair "${configurationDirectoryName}/${name}.conf" {
>                text = ''
> -                SYSTEM_PATH=${cfg.path}
> +                ${optionalString (cfg.flake == null) ''
> +                  SYSTEM_PATH=${cfg.path}
> +                ''}
> +                ${optionalString (cfg.flake != null) ''
> +                  FLAKE=${cfg.flake}

question(i don't know the answer): this is parsed by perl and shell right? or is it something else? is it ever the case that flake refs contain characters that should be quoted here?
