From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: init at 1.33.2
Date: Tue, 06 Feb 2024 20:51:03 +0000
Message-ID: <278526.rc1480524611@nixpkgs.nixlore.dev>
In-Reply-To: <278526.rc1479273027@nixpkgs.nixlore.dev>
References: <278526@nixpkgs.nixlore.dev> <278526.rc1479273027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278526#discussion_r1480524611
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/overseerr.nix b/nixos/modules/services/misc/overseerr.nix
> @@ -0,0 +1,64 @@
> [...]
> +  meta.maintainers = [ maintainers.caarlos0 ];
> +
> +  options.services.overseerr = {
> +    enable = mkEnableOption (mdDoc ''
> +      Request management and media discovery tool for the Plex ecosystem
> +    '');
> +
> +    openFirewall = mkOption {

mkOption with type bool and default value false is basically what mkEnableOption is, but mkEnableOption has less boilerplate.
