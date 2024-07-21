From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xkb: extract from xserver
Date: Sun, 21 Jul 2024 17:44:26 +0000
Message-ID: <308475.rc1685784533@nixpkgs.nixlore.dev>
In-Reply-To: <308475@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475#discussion_r1685784533
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/xkb.nix b/nixos/modules/services/desktops/xkb.nix
> @@ -41,19 +148,17 @@ in
> [...]
>  
>    config = lib.mkIf cfg.enable {
> -    environment.etc."X11/xkb".source = config.services.xkb.dir;
> +    environment = {
> +      etc."X11/xkb".source = config.services.xkb.dir;
> +      # runtime override supported by multiple libraries e. g. libxkbcommon
> +      # https://xkbcommon.org/doc/current/group__include-path.html
> +      sessionVariables.XKB_CONFIG_ROOT = config.services.xkb.dir;

Regarding the commit message

> environment.sessionVariables.XKB_CONFIG_ROOT is not always set to make
> things more consistent.

Did you mean “_now_ always set” as it was not always set before either?
