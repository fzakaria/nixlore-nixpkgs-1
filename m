From: "rawkode" <rawkode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: fix wayland option
Date: Thu, 06 Jun 2024 15:22:47 +0000
Message-ID: <317457.rc1629747292@nixpkgs.nixlore.dev>
In-Reply-To: <317457.rc1628740043@nixpkgs.nixlore.dev>
References: <317457@nixpkgs.nixlore.dev> <317457.rc1628740043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317457#discussion_r1629747292
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -8,6 +8,13 @@ in {
> [...]
>      services.espanso = {
>        enable = mkEnableOption "Espanso";
> +      wayland = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          Use the Wayland compatible espanso package
> +        '';

The module already uses this option and is currently broken because of it. I could have also removed the `mkIf` and we could allow people to set the wayland package manually, but there is a growing convention across other packages to support the wayland option.
