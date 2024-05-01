From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/espanso: add wayland and package option
Date: Wed, 01 May 2024 20:56:11 +0000
Message-ID: <285138.rc1586816135@nixpkgs.nixlore.dev>
In-Reply-To: <285138.rc1478367044@nixpkgs.nixlore.dev>
References: <285138@nixpkgs.nixlore.dev> <285138.rc1478367044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285138#discussion_r1586816135
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -6,19 +6,28 @@ in {
> [...]
> +    services.espanso = {
> +      enable = mkEnableOption (lib.mdDoc "Espanso");
> +      package = mkPackageOption pkgs "espanso" { };
> +      wayland = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc "Use the Wayland build of Espanso.";
> +      };

Is there a reason to use a second variable (`cfg.wayland`) as opposed to having users specify `package = pkgs.espanso-wayland`? It seems like the latter is more common and a little less complex.
