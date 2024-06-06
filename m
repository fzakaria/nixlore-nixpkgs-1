From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: fix wayland option
Date: Thu, 06 Jun 2024 03:50:40 +0000
Message-ID: <317457.rc1628740043@nixpkgs.nixlore.dev>
In-Reply-To: <317457.patch.f13e08ac0e69@nixpkgs.nixlore.dev>
References: <317457@nixpkgs.nixlore.dev> <317457.patch.f13e08ac0e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317457#discussion_r1628740043
X-GitHub-Login: jtbx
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

You can just make this a one liner
```suggestion
        description = "Whether to use the Wayland compatible Espanso package";
```
