From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: add wayland and package option
Date: Sat, 01 Jun 2024 21:23:17 +0000
Message-ID: <285138.rc1623283949@nixpkgs.nixlore.dev>
In-Reply-To: <285138.patch.2c9c781478b0@nixpkgs.nixlore.dev>
References: <285138@nixpkgs.nixlore.dev> <285138.patch.2c9c781478b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285138#discussion_r1623283949
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -6,19 +6,25 @@ in {
> [...]
> +      package = mkPackageOption pkgs "espanso" {
> +        example = "pkgs.espanso-wayland";
> +      };
> +    };
>    };
>  
>    config = mkIf cfg.enable {
> +    services.espanso.package = mkIf cfg.wayland pkgs.espanso-wayland;

the `wayland` option does not exist

enabling the espanso service prevents building NixOS
