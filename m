From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Sun, 26 May 2024 13:30:15 +0000
Message-ID: <312268.rc1615203848@nixpkgs.nixlore.dev>
In-Reply-To: <312268.patch.164f66169a0b@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev> <312268.patch.164f66169a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#discussion_r1615203848
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -110,6 +110,18 @@ in
> [...]
> +      type = lib.types.listOf lib.types.package;
> +      default = config.fonts.packages;
> +      defaultText = lib.literalExpression "fonts.packages";
> +      example = lib.literalExpression "with pkgs; [ source-han-sans ]";
> +      description = ''
> +        Font packages to use in Steam.
> +
> +        Defaults to system fonts, but could be overridden to use other fonts — useful for users who would like to customize CJK fonts used in Steam. According to the [upstream issue](https://github.com/ValveSoftware/steam-for-linux/issues/10422#issuecomment-1944396010), steam only follows the fontconfig in user's home.

Also, small nitpicks: "Steam" should be capitalized, and "fontconfig" isn't entirely accurate. Maybe just remove that sentence entirely?
