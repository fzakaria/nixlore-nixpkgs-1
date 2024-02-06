From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: init at 1.33.2
Date: Tue, 06 Feb 2024 20:51:17 +0000
Message-ID: <278526.rc1480524847@nixpkgs.nixlore.dev>
In-Reply-To: <278526.rc1479272882@nixpkgs.nixlore.dev>
References: <278526@nixpkgs.nixlore.dev> <278526.rc1479272882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278526#discussion_r1480524847
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/overseerr.nix b/nixos/modules/services/misc/overseerr.nix
> @@ -0,0 +1,64 @@
> [...]
> +let
> +  cfg = config.services.overseerr;
> +in
> +{
> +  meta.maintainers = [ maintainers.caarlos0 ];
> +
> +  options.services.overseerr = {
> +    enable = mkEnableOption (mdDoc ''

I don't think this was resolved. I meant remove the `mdDoc` function, and keep the the actual string. All options should have a description.

`lib.mdDoc` does nothing to the string, so only the function should be removed - and this applies to all usages of it. (I just saw nu-nu-ko above brought up the same topic.)
